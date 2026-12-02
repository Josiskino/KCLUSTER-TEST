import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connectivity_provider.g.dart';

/// Reports available interfaces. Requests still handle Internet failures.
@riverpod
Stream<bool> hasConnection(Ref ref) async* {
  final connectivity = Connectivity();
  yield _isConnected(await connectivity.checkConnectivity());
  yield* connectivity.onConnectivityChanged.map(_isConnected).distinct();
}

bool _isConnected(List<ConnectivityResult> interfaces) =>
    interfaces.any((result) => result != ConnectivityResult.none);
