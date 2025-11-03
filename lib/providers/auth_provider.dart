// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import '../services/auth_service.dart';
// import '../models/user_model.dart';
//
// class AuthProvider with ChangeNotifier {
//   final AuthService _authService;
//   UserModel? _user;
//   bool _isLoading = false;
//   String? _error;
//
//   AuthProvider(this._authService);
//
//   UserModel? get user => _user;
//   bool get isLoading => _isLoading;
//   String? get error => _error;
//
//   Future<void> initialize() async {
//     _authService.authStateChanges.listen((User? firebaseUser) async {
//       if (firebaseUser == null) {
//         _user = null;
//       } else {
//         // Check if email is verified and get user data
//         await firebaseUser.reload();
//         final currentUser = FirebaseAuth.instance.currentUser;
//
//         if (currentUser != null && currentUser.emailVerified) {
//           try {
//             _user = UserModel(
//               uid: currentUser.uid,
//               email: currentUser.email!,
//               fullName: currentUser.displayName ?? 'User',
//               createdAt: DateTime.now(),
//               isEmailVerified: true,
//             );
//           } catch (e) {
//             _user = null;
//           }
//         } else {
//           _user = null;
//         }
//       }
//       notifyListeners();
//     });
//   }
//
//   Future<void> signUp(String email, String password, String fullName) async {
//     _isLoading = true;
//     _error = null;
//     notifyListeners();
//
//     try {
//       _user = await _authService.signUpWithEmail(email, password, fullName);
//       _error = null;
//     } catch (e) {
//       _error = e.toString();
//       rethrow;
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
//
//   Future<void> signIn(String email, String password) async {
//     _isLoading = true;
//     _error = null;
//     notifyListeners();
//
//     try {
//       _user = await _authService.signInWithEmail(email, password);
//       _error = null;
//     } catch (e) {
//       _error = e.toString();
//       rethrow;
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
//
//   Future<void> signOut() async {
//     await _authService.signOut();
//     _user = null;
//     notifyListeners();
//   }
//
//   void clearError() {
//     _error = null;
//     notifyListeners();
//   }
// }
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import '../models/user_model.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService;
  UserModel? _user;
  bool _isLoading = false;
  String? _error;

  AuthProvider(this._authService);

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> initialize() async {
    _authService.authStateChanges.listen((User? firebaseUser) async {
      if (firebaseUser == null) {
        _user = null;
      } else {
        await firebaseUser.reload();
        final currentUser = FirebaseAuth.instance.currentUser;

        if (currentUser != null && currentUser.emailVerified) {
          _user = UserModel(
            uid: currentUser.uid,
            email: currentUser.email!,
            fullName: currentUser.displayName ?? 'User',
            createdAt: DateTime.now(),
            isEmailVerified: true,
          );
        } else {
          _user = null;
        }
      }
      notifyListeners();
    });
  }

  Future<void> signUp(String email, String password, String fullName) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _user = await _authService.signUpWithEmail(email, password, fullName);
      _error = null;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signIn(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _user = await _authService.signInWithEmail(email, password);
      _error = null;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
    _user = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void updateUserProfile(UserModel updatedUser) {}
}