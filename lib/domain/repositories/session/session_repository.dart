import '../../entities/session/app_session.dart';

abstract interface class SessionRepository {
  Future<AppSession> restoreOrCreate();
}
