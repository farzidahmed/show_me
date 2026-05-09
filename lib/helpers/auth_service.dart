import 'dart:developer';

import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Must be called once before any sign-in attempt (e.g. in main())
  Future<void> initializeGoogleSignIn() async {
    await GoogleSignIn.instance.initialize();
  }

  Future<User?> signInWithGoogle() async {
    try {
      // Use the new v7 API: authenticate() instead of signIn()
      final GoogleSignInAccount googleUser =
          await GoogleSignIn.instance.authenticate();

      // Get the authentication details (for idToken)
      final googleAuth = googleUser.authentication;

      // Get the authorization details (for accessToken)
      final clientAuth = await googleUser.authorizationClient.authorizeScopes([
        'email',
        'profile',
      ]);

      final AuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: clientAuth.accessToken,
      );

      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );
      final User? user = userCredential.user;

      if (user != null) {
        log('✅ Firebase Auth successful: ${user.email}');

        // socialLoginRx.socialLogin(token: clientAuth.accessToken);

        await socialLoginRx
            .socialLogin(token: clientAuth.accessToken)
            .waitingForSucess()
            .then((success) {
              if (success) {
                NavigationService.navigateToReplacementUntil(
                  Routes.navigationScreen,
                );
              }
            });
      } else {
        signOut();
        ToastUtil.showErrorMessage('Login failed. Try again.');
      }

      return user;
    } catch (e) {
      log('Error in Google Sign In: $e');
      return null;
    }
  }

  Future<void> signOut() async {
    await GoogleSignIn.instance.signOut();
    await _auth.signOut();
  }
}
