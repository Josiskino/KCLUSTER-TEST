import '../../domain/entities/session/app_session.dart';
import '../../domain/repositories/session/session_repository.dart';
import '../datasources/remote/firebase/session_firebase_data_source.dart';

final class SessionRepositoryImpl implements SessionRepository {
  const SessionRepositoryImpl(this._source);

  final SessionFirebaseDataSource _source;

  @override
  Future<AppSession> restoreOrCreate() async {
    final user = await _source.restoreOrSignIn();
    return AppSession(uid: user.uid, isAnonymous: user.isAnonymous);
  }
}
