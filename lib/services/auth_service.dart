import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import 'hive_service.dart';

class AuthState {
  final bool signedIn;
  final String role;
  final AppUser? user;
  AuthState({required this.signedIn, this.role = 'user', this.user});
}

class AuthService with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final StreamController<AuthState?> _controller = StreamController.broadcast();
  Stream<AuthState?> get authState => _controller.stream;

  AuthService() {
    _auth.authStateChanges().listen(_onFirebaseAuthChanged);
  }

  Future<void> _onFirebaseAuthChanged(User? fbUser) async {
    if (fbUser == null) {
      await HiveService.clear();
      _controller.add(AuthState(signedIn: false));
      notifyListeners();
      return;
    }

    final doc = await _db.collection('users').doc(fbUser.uid).get();
    final role = doc.exists ? (doc.data()?['role'] ?? 'user') : 'user';
    final appUser =
    AppUser(uid: fbUser.uid, email: fbUser.email ?? '', role: role);
    await HiveService.saveUser(appUser);
    _controller.add(AuthState(signedIn: true, role: role, user: appUser));
    notifyListeners();
  }

  Future<String?> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<String?> register(String email, String password, String role) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      await _db
          .collection('users')
          .doc(cred.user!.uid)
          .set({'email': email, 'role': role});
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
