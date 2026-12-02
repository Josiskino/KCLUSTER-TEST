import 'package:firebase_auth/firebase_auth.dart';

final class SessionFirebaseDataSource {
  const SessionFirebaseDataSource(this._auth);

  final FirebaseAuth _auth;

  Future<User> restoreOrSignIn() async {
    final restored = await _auth.authStateChanges().first;
    if (restored != null) return restored;

    final credential = await _auth.signInAnonymously();
    final user = credential.user;
    if (user == null) throw StateError('Firebase did not return a session.');
    return user;
  }
}
