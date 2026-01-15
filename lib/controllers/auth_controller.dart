import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../firebase/firestore_service.dart';

class AuthController extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _username = '';
  String _userId = '';

  bool get isLoggedIn => _isLoggedIn;
  String get username => _username;
  String get userId => _userId;

  AuthController() {
    _checkLoginStatus();
    // Listen to Firebase auth state changes
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user != null) {
        _isLoggedIn = true;
        _userId = user.uid;
        _username = user.email ?? '';
        notifyListeners();
      } else {
        _isLoggedIn = false;
        _userId = '';
        _username = '';
        notifyListeners();
      }
    });
  }

  Future<void> _checkLoginStatus() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      _isLoggedIn = true;
      _userId = user.uid;
      _username = user.email ?? '';
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user != null) {
        // Update user info in Firestore
        await FirestoreService.instance.upsertUser(
          uid: credential.user!.uid,
          email: credential.user!.email,
        );
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> register(String email, String password) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      if (credential.user != null) {
        // Create user document in Firestore
        await FirestoreService.instance.upsertUser(
          uid: credential.user!.uid,
          email: credential.user!.email,
        );
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    // State akan otomatis update melalui authStateChanges listener
  }
}
