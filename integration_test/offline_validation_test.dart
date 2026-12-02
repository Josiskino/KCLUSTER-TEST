import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:kcluster/config/firebase/firebase_config.dart';
import 'package:kcluster/data/datasources/remote/firebase/intervention_firebase_data_source.dart';
import 'package:kcluster/data/datasources/remote/firebase/session_firebase_data_source.dart';
import 'package:kcluster/data/repositories/intervention_repository_impl.dart';
import 'package:kcluster/data/repositories/session_repository_impl.dart';
import 'package:kcluster/domain/entities/interventions/intervention.dart';

const _timeout = Duration(seconds: 25);

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('syncs an offline validation to a different session', (_) async {
    final config = FirebaseConfig.forBuild();
    final host = config.emulatorHost;
    if (host == null || config.options.projectId != 'demo-kcluster') {
      fail('Run the test against the KCLUSTER Firebase emulators.');
    }

    final id = 'sync-test-${DateTime.now().microsecondsSinceEpoch}';
    final base = Uri(
      scheme: 'http',
      host: host,
      port: 8080,
      path: '/v1/projects/demo-kcluster/databases/(default)/documents/workspaces/demo/interventions',
    );
    final client = HttpClient();
    addTearDown(client.close);
    await _writeFixture(client, base, id);
    addTearDown(() async {
      await _emulatorRequest(
        client,
        'DELETE',
        base.replace(path: '${base.path}/$id'),
      );
    });

    final technician = await _connect(config, null, host);
    final manager = await _connect(config, 'manager', host);
    expect(technician.uid, isNot(manager.uid));

    expect(
      (await _observe(manager.repository, id)).status,
      InterventionStatus.scheduled,
    );
    await _observe(technician.repository, id);
    await technician.firestore.disableNetwork();

    final pending = _observe(technician.repository, id, pending: true);
    final write = technician.repository.validate(id);
    final local = await pending;
    expect(local.status, InterventionStatus.completed);
    expect(local.sync, InterventionSync.pending);
    expect(
      (await _observe(manager.repository, id)).status,
      InterventionStatus.scheduled,
    );

    final remote = _observe(manager.repository, id, completed: true);
    await technician.firestore.enableNetwork();
    expect((await write.timeout(_timeout)).isRight(), isTrue);
    final synced = await remote;
    expect(synced.completedBy, technician.uid);
    expect(synced.completedAt, isNotNull);
    expect(synced.sync, InterventionSync.synced);
  });
}

Future<
  ({
    String uid,
    FirebaseFirestore firestore,
    InterventionRepositoryImpl repository,
  })
>
_connect(FirebaseConfig config, String? name, String host) async {
  final app = await Firebase.initializeApp(name: name, options: config.options);
  if (name != null) addTearDown(app.delete);
  final auth = FirebaseAuth.instanceFor(app: app);
  await auth.useAuthEmulator(host, 9099, automaticHostMapping: false);
  final sessions = SessionRepositoryImpl(SessionFirebaseDataSource(auth));
  final session = await sessions.restoreOrCreate().timeout(_timeout);
  expect(session.isAnonymous, isTrue);
  expect((await sessions.restoreOrCreate().timeout(_timeout)).uid, session.uid);
  final uid = session.uid;
  final firestore = FirebaseFirestore.instanceFor(app: app)
    ..useFirestoreEmulator(host, 8080, automaticHostMapping: false);
  return (
    uid: uid,
    firestore: firestore,
    repository: InterventionRepositoryImpl(
      InterventionFirebaseDataSource(firestore),
      uid: uid,
    ),
  );
}

Future<Intervention> _observe(
  InterventionRepositoryImpl repository,
  String id, {
  bool pending = false,
  bool completed = false,
}) => repository
    .watchInterventions()
    .where((feed) => pending || !feed.isFromCache)
    .expand((feed) => feed.items)
    .firstWhere(
      (item) =>
          item.id == id &&
          (item.sync == InterventionSync.pending) == pending &&
          (!completed || item.status == InterventionStatus.completed),
    )
    .timeout(_timeout);

Future<void> _writeFixture(HttpClient client, Uri base, String id) =>
    _emulatorRequest(
      client,
      'POST',
      base.replace(queryParameters: {'documentId': id}),
      body: {
        'fields': {
          'title': {'stringValue': 'Offline test intervention'},
          'address': {'stringValue': 'Test site'},
          'description': {'stringValue': 'Verify validation can be queued.'},
          'latitude': {'doubleValue': 6.13},
          'longitude': {'doubleValue': 1.22},
          'status': {'stringValue': 'scheduled'},
          'scheduledAt': {
            'timestampValue': DateTime.now().toUtc().toIso8601String(),
          },
        },
      },
    );

Future<void> _emulatorRequest(
  HttpClient client,
  String method,
  Uri url, {
  Map<String, Object?>? body,
}) async {
  final request = await client.openUrl(method, url);
  request.headers.set(HttpHeaders.authorizationHeader, 'Bearer owner');
  if (body != null) {
    request.headers.contentType = ContentType.json;
    request.write(jsonEncode(body));
  }
  final response = await request.close();
  final content = await utf8.decoder.bind(response).join();
  expect(response.statusCode, 200, reason: content);
}
