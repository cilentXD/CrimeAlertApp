import 'package:flutter/foundation.dart';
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

  /// Stores the verification ID received during phone auth for OTP verification.
  String? _verificationId;

  /// Getter so the UI can check whether a verification ID is available.
  String? get verificationId => _verificationId;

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
    } on FirebaseAuthException catch (e) {
      debugPrint('Error signing in: ${e.message}');
      rethrow;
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
    } on FirebaseAuthException catch (e) {
      debugPrint('Error signing up: ${e.message}');
      rethrow;
    }
  }

  /// Signs in using Google OAuth.
  ///
  /// If the user closes the Google Sign-In flow the method returns `null`.
  Future<User?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);
      return userCredential.user;
    } catch (e) {
      debugPrint('Error signing in with Google: $e');
      return null;
    }
  }

  /// Signs in using Facebook OAuth.
  Future<User?> signInWithFacebook() async {
    try {
      final LoginResult loginResult = await FacebookAuth.instance.login();

      final OAuthCredential facebookAuthCredential = FacebookAuthProvider.credential(loginResult.accessToken!.token);

      final UserCredential userCredential = await _firebaseAuth.signInWithCredential(facebookAuthCredential);
      return userCredential.user;
    } catch (e) {
      debugPrint('Error signing in with Facebook: $e');
      return null;
    }
  }

  /// Initiates phone number verification.
  ///
  /// On Android, auto-verification may complete the sign-in automatically
  /// via [verificationCompleted]. Otherwise, an OTP will be sent and
  /// [codeSent] stores the [_verificationId] for later use with [verifyOtp].
  Future<void> signInWithPhone({required String phoneNumber}) async {
    try {
      await _firebaseAuth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _firebaseAuth.signInWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          debugPrint('Phone verification failed: ${e.message}');
        },
        codeSent: (String verificationId, int? resendToken) {
          _verificationId = verificationId;
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          _verificationId = verificationId;
        },
      );
    } catch (e) {
      debugPrint('Error signing in with phone: $e');
      rethrow;
    }
  }

  /// Verifies the OTP sent to the user's phone.
  ///
  /// Must be called after [signInWithPhone] has stored a verification ID.
  Future<User?> verifyOtp({required String otp}) async {
    if (_verificationId == null) {
      debugPrint('No verification ID available. Call signInWithPhone first.');
      return null;
    }
    try {
      final PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: otp,
      );
      final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);
      _verificationId = null;
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      debugPrint('Error verifying OTP: ${e.message}');
      rethrow;
    }
  }

  /// Signs the current user out from all providers.
  Future<void> signOut() async {
    await Future.wait([
      _firebaseAuth.signOut(),
      _googleSignIn.signOut(),
      FacebookAuth.instance.logOut(),
    ]);
  }
}
