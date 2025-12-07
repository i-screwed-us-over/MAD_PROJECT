import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hawahawa/models/user_model.dart';

class AuthState {
  final bool isAuthenticated;
  final bool isLoading;
  final String? error;
  final User? firebaseUser;
  final UserProfile? userProfile;

  const AuthState({
    this.isAuthenticated = false,
    this.isLoading = false,
    this.error,
    this.firebaseUser,
    this.userProfile,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    bool? isLoading,
    String? error,
    User? firebaseUser,
    UserProfile? userProfile,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      firebaseUser: firebaseUser ?? this.firebaseUser,
      userProfile: userProfile ?? this.userProfile,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  AuthNotifier() : super(const AuthState()) {
    _initializeAuth();
  }

  void _initializeAuth() {
    _auth.authStateChanges().listen((User? user) async {
      if (user != null) {
        // User is logged in - fetch their profile
        try {
          final docSnapshot = await _firestore
              .collection('users')
              .doc(user.uid)
              .get();

          final userProfile = UserProfile(
            uid: user.uid,
            email: user.email ?? '',
            displayName: user.displayName ?? 'User',
            username:
                docSnapshot.data()?['username'] ??
                'user_${user.uid.substring(0, 6)}',
            createdAt: DateTime.parse(
              docSnapshot.data()?['createdAt'] ??
                  DateTime.now().toIso8601String(),
            ),
            selectedLocationId:
                docSnapshot.data()?['selectedLocationId'] ?? 'default',
          );

          state = AuthState(
            isAuthenticated: true,
            isLoading: false,
            firebaseUser: user,
            userProfile: userProfile,
          );
        } catch (e) {
          print('Error fetching user profile: $e');
          state = AuthState(
            isAuthenticated: true,
            isLoading: false,
            firebaseUser: user,
            error: null,
          );
        }
      } else {
        state = const AuthState(isAuthenticated: false);
      }
    });
  }

  Future<void> signup(String email, String password, String displayName) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Update display name
      await userCredential.user?.updateDisplayName(displayName);

      // Create user profile in Firestore
      final userProfile = UserProfile(
        uid: userCredential.user!.uid,
        email: email,
        displayName: displayName,
        username: displayName.toLowerCase().replaceAll(' ', '_'),
        createdAt: DateTime.now(),
        selectedLocationId: 'default',
      );

      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'email': email,
        'displayName': displayName,
        'username': userProfile.username,
        'createdAt': DateTime.now().toIso8601String(),
        'selectedLocationId': 'default',
      });

      state = AuthState(
        isAuthenticated: true,
        isLoading: false,
        firebaseUser: userCredential.user,
        userProfile: userProfile,
      );
    } on FirebaseAuthException catch (e) {
      String errorMessage = 'Signup failed';
      if (e.code == 'weak-password') {
        errorMessage = 'Password is too weak';
      } else if (e.code == 'email-already-in-use') {
        errorMessage = 'Email already exists';
      } else if (e.code == 'invalid-email') {
        errorMessage = 'Invalid email address';
      }
      state = state.copyWith(isLoading: false, error: errorMessage);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Signup error: $e');
    }
  }

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Fetch user profile from Firestore
      final docSnapshot = await _firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .get();

      final userProfile = UserProfile(
        uid: userCredential.user!.uid,
        email: email,
        displayName: userCredential.user!.displayName ?? 'User',
        username:
            docSnapshot.data()?['username'] ??
            'user_${userCredential.user!.uid.substring(0, 6)}',
        createdAt: DateTime.parse(
          docSnapshot.data()?['createdAt'] ?? DateTime.now().toIso8601String(),
        ),
        selectedLocationId:
            docSnapshot.data()?['selectedLocationId'] ?? 'default',
      );

      state = AuthState(
        isAuthenticated: true,
        isLoading: false,
        firebaseUser: userCredential.user,
        userProfile: userProfile,
      );
    } on FirebaseAuthException catch (e) {
      String errorMessage = 'Login failed';
      if (e.code == 'user-not-found') {
        errorMessage = 'User not found';
      } else if (e.code == 'wrong-password') {
        errorMessage = 'Wrong password';
      } else if (e.code == 'invalid-email') {
        errorMessage = 'Invalid email address';
      }
      state = state.copyWith(isLoading: false, error: errorMessage);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Login error: $e');
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    try {
      await _auth.signOut();
      state = const AuthState(isAuthenticated: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Logout error: $e');
    }
  }

  Future<void> updateSelectedLocation(String locationId) async {
    if (state.firebaseUser == null) return;

    try {
      await _firestore.collection('users').doc(state.firebaseUser!.uid).update({
        'selectedLocationId': locationId,
      });

      final updatedProfile = state.userProfile?.copyWith(
        selectedLocationId: locationId,
      );
      state = state.copyWith(userProfile: updatedProfile);
    } catch (e) {
      print('Error updating location: $e');
    }
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
