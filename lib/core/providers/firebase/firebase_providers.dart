import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../config/firebase/firebase_config.dart';
import '../../../data/datasources/remote/firebase/session_firebase_data_source.dart';
import '../../../data/repositories/session_repository_impl.dart';
import '../../../domain/entities/session/app_session.dart';
import '../../../domain/repositories/session/session_repository.dart';
import '../config/flavor_provider.dart';

part 'firebase_providers.g.dart';

@Riverpod(keepAlive: true)
FirebaseConfig firebaseConfig(Ref ref) =>
    FirebaseConfig.forBuild(flavor: ref.watch(flavorConfigProvider).flavor);

@Riverpod(keepAlive: true)
Future<FirebaseApp> firebaseApp(Ref ref) {
  final config = ref.watch(firebaseConfigProvider);
  return Firebase.initializeApp(options: config.options);
}

@Riverpod(keepAlive: true)
Future<FirebaseAuth> firebaseAuth(Ref ref) async {
  final app = await ref.watch(firebaseAppProvider.future);
  final auth = FirebaseAuth.instanceFor(app: app);
  final host = ref.read(firebaseConfigProvider).emulatorHost;
  if (host != null) {
    await auth.useAuthEmulator(host, 9099, automaticHostMapping: false);
  }
  return auth;
}

@Riverpod(keepAlive: true)
Future<FirebaseFirestore> firestore(Ref ref) async {
  final app = await ref.watch(firebaseAppProvider.future);
  final database = FirebaseFirestore.instanceFor(app: app);
  final host = ref.read(firebaseConfigProvider).emulatorHost;
  if (host != null) {
    database.useFirestoreEmulator(host, 8080, automaticHostMapping: false);
  }
  return database;
}

@Riverpod(keepAlive: true)
Future<SessionRepository> sessionRepository(Ref ref) async {
  final auth = await ref.watch(firebaseAuthProvider.future);
  return SessionRepositoryImpl(SessionFirebaseDataSource(auth));
}

@Riverpod(keepAlive: true)
Future<AppSession> appSession(Ref ref) async {
  final repository = await ref.watch(sessionRepositoryProvider.future);
  return repository.restoreOrCreate();
}
