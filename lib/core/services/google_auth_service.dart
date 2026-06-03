library google_auth_service;

import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';

/// Service for Google Authentication
class GoogleAuthService {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [
      'email',
      'https://www.googleapis.com/auth/userinfo.profile',
    ],
  );

  /// Signs in the user using Google Sign-In.
  /// Returns a [GoogleSignInAccount] if successful, or `null` if cancelled or failed.
  Future<GoogleSignInAccount?> signIn() async {
    try {
      // First, sign out to ensure clean state
      await _googleSignIn.signOut();
      
      // Attempt sign-in
      final GoogleSignInAccount? account = await _googleSignIn.signIn();
      
      if (account == null) {
        debugPrint('Google Sign-In: User cancelled the sign-in');
        return null;
      }
      
      debugPrint('Google Sign-In: Success - ${account.email}');
      return account;
    } catch (error) {
      debugPrint('Google Sign-In Error: $error');
      rethrow;
    }
  }

  /// Signs out the current user from Google.
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      debugPrint('Google Sign-Out: Success');
    } catch (error) {
      debugPrint('Google Sign-Out Error: $error');
    }
  }

  /// Checks if a user is currently signed in with Google.
  Future<bool> isSignedIn() async {
    return await _googleSignIn.isSignedIn();
  }

  /// Returns the currently signed-in Google account.
  GoogleSignInAccount? get currentUser => _googleSignIn.currentUser;
  
  /// Disconnect from Google (revokes access)
  Future<void> disconnect() async {
    try {
      await _googleSignIn.disconnect();
      debugPrint('Google Disconnect: Success');
    } catch (error) {
      debugPrint('Google Disconnect Error: $error');
    }
  }
}
