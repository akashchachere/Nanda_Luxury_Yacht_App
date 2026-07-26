import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/app_state.dart';
import '/backend/backend.dart';
import 'package:stream_transform/stream_transform.dart';
import 'firebase_auth_manager.dart';

export 'firebase_auth_manager.dart';

final _authManager = FirebaseAuthManager();
FirebaseAuthManager get authManager => _authManager;

String get currentUserEmail =>
    currentUserDocument?.email ?? currentUser?.email ?? '';

String get currentUserUid => currentUser?.uid ?? '';

String get currentUserDisplayName =>
    currentUserDocument?.displayName ?? currentUser?.displayName ?? '';

String get currentUserPhoto =>
    currentUserDocument?.photoUrl ?? currentUser?.photoUrl ?? '';

String get currentPhoneNumber =>
    currentUserDocument?.phoneNumber ?? currentUser?.phoneNumber ?? '';

String get currentJwtToken => _currentJwtToken ?? '';

bool get currentUserEmailVerified => currentUser?.emailVerified ?? false;

/// Resolves the account type from every collection used by earlier versions of
/// this FlutterFlow project.  Older accounts may exist in `grah`, while newer
/// signup flows write to `users`; vendor onboarding has also used both
/// `vendor` and `vendors`.  A missing or malformed role safely defaults to a
/// customer account instead of sending every authenticated user to the vendor
/// dashboard.
Future<bool> currentUserIsVendor() async {
  final user = currentUser;
  if (user == null) return false;

  final cachedRole = FFAppState().userRole.trim().toLowerCase();
  if (cachedRole == 'vendor') return true;
  if (cachedRole == 'user') return false;

  bool isVendorData(Map<String, dynamic>? data) {
    if (data == null) return false;
    final role = (data['role'] ?? data['userRole'] ?? data['userType'] ??
            data['accountType'] ?? '')
        .toString()
        .trim()
        .toLowerCase();
    if (role == 'user' || role == 'customer' || role == 'guest') {
      return false;
    }
    return data['isVendor'] == true ||
        role == 'vendor' ||
        role == 'owner' ||
        role == 'partner';
  }

  try {
    final firestore = FirebaseFirestore.instance;
    for (final collection in ['grah', 'users']) {
      final document =
          await firestore.collection(collection).doc(user.uid).get();
      if (document.exists) {
        return isVendorData(document.data());
      }
    }
    for (final collection in ['vendor', 'vendors']) {
      final document =
          await firestore.collection(collection).doc(user.uid).get();
      if (document.exists && isVendorData(document.data())) {
        return true;
      }
    }
  } catch (error) {
    debugPrint('Unable to resolve account role: $error');
  }
  return false;
}

/// Create a Stream that listens to the current user's JWT Token, since Firebase
/// generates a new token every hour.
String? _currentJwtToken;
final jwtTokenStream = FirebaseAuth.instance
    .idTokenChanges()
    .map((user) async => _currentJwtToken = await user?.getIdToken())
    .asBroadcastStream();

DocumentReference? get currentUserReference =>
    loggedIn ? GrahRecord.collection.doc(currentUser!.uid) : null;

GrahRecord? currentUserDocument;
final authenticatedUserStream = FirebaseAuth.instance
    .authStateChanges()
    .map<String>((user) => user?.uid ?? '')
    .switchMap(
      (uid) => uid.isEmpty
          ? Stream.value(null)
          : GrahRecord.getDocument(GrahRecord.collection.doc(uid))
              .handleError((_) {}),
    )
    .map((user) {
  currentUserDocument = user;

  return currentUserDocument;
}).asBroadcastStream();

class AuthUserStreamWidget extends StatelessWidget {
  const AuthUserStreamWidget({Key? key, required this.builder})
      : super(key: key);

  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) => StreamBuilder(
        stream: authenticatedUserStream,
        builder: (context, _) => builder(context),
      );
}
