import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/firebase_auth_service.dart';

final Provider<FirebaseAuthService> firebaseAuthServiceProvider =
    Provider<FirebaseAuthService>((Ref ref) {
      return FirebaseAuthService();
    });

final StreamProvider<User?> authStateChangesProvider = StreamProvider<User?>((
  Ref ref,
) {
  return ref.watch(firebaseAuthServiceProvider).authStateChanges();
});
