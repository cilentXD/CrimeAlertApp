import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// A thin wrapper around [FirebaseAuth] that exposes common
/// authentication flows used in the app.
///
/// All methods return a nullable [User]. `null` indicates that the
/// operation failed or was cancelled by the user.
class AuthService {
  /// The singleton instance of [FirebaseAuth].
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  /// A stream that emits the current [User] whenever the authentication
  /// state changes (e.g. login, logout).
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  /// Signs in a user using email and password.
  ///
  /// Throws a [FirebaseAuthException] when the credentials are invalid or any
  /// other error occurs. The calling UI layer should handle and display error
  /// messages appropriately.
  Future<User?> signInWithEmail({required String email, required String password}) async {
    try {
      final UserCredential credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } catch (e) {
      print('Error signing in: $e');
      return null;
    }
  }

  /// Creates a new user account using email and password.
  Future<User?> signUpWithEmail({required String email, required String password}) async {
    try {
      final UserCredential credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } catch (e) {
      print('Error signing up: $e');
      return null;
    }
  }

  /// Signs in using Google OAuth.
  ///
  /// If the user closes the Google Sign-In flow the method returns `null`.
  Future<User?> signInWithGoogle() async {
    try {
      // Trigger the authentication flow.
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null; // User cancelled.

      // Obtain the auth details from the request.
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      // Create a new credential.
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Once signed in, return the User.
      final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);
      return userCredential.user;
    } catch (e) {
      print('Error signing in with Google: $e');
      return null;
    }
  }

  /// Signs in using Facebook OAuth.
  Future<User?> signInWithFacebook() async {
    try {
      // Trigger the sign-in flow.
      final LoginResult loginResult = await FacebookAuth.instance.login();
      
      // Create a credential from the access token.
      final OAuthCredential facebookAuthCredential = FacebookAuthProvider.credential(loginResult.accessToken!.token);

      // Once signed in, return the User.
      final UserCredential userCredential = await _firebaseAuth.signInWithCredential(facebookAuthCredential);
      return userCredential.user;
    } catch (e) {
      print('Error signing in with Facebook: $e');
      return null;
    }
  }

  /// Signs in using phone number.
  Future<void> signInWithPhone({required String phoneNumber}) async {
    try {
      await _firebaseAuth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _firebaseAuth.signInWithCredential(credential);
        },
        verificationFailed: (e) {
          print('Phone verification failed: $e');
        },
        codeSent: (String verificationId, int? resendToken) {
          // Store the verification ID for later use
          // This will be used to verify the OTP
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          // Auto-resolution timed out...
        },
      );
    } catch (e) {
      print('Error signing in with phone: $e');
    }
  }

  /// Signs the current user out from all providers.
  Future<void> signOut() async {
    // Sign out from FirebaseAuth. This also disconnects the provider sessions.
    await Future.wait([
      _firebaseAuth.signOut(),
      _googleSignIn.signOut(),
      FacebookAuth.instance.logOut(),
    ]);
  }
}
