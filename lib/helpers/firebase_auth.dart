import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthHelper {
  FirebaseAuthHelper._();
  static FirebaseAuthHelper? _instance;
  static FirebaseAuthHelper? get getInstance {
    if (_instance == null) _instance = FirebaseAuthHelper._();
    return _instance!;
  }

  FirebaseAuth _auth = FirebaseAuth.instance;
  User? user;
  Future<bool> registerbyUserandEmail({
    required String email,
    required String password,
    String? name,
  }) async {
    await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    user = _auth.currentUser;
    user?.updateDisplayName(name);
    return true;
  }

 

  loginInWithEmailandPassword({
    required String email,
    required String password,
    String? name,
  }) async {
    UserCredential? _user = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    _user.user?.updateDisplayName(name);
  }
}
