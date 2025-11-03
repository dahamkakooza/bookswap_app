// import 'package:firebase_auth/firebase_auth.dart';
// import '../models/user_model.dart';
// import 'firestore_service.dart';
//
// class AuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirestoreService _firestoreService = FirestoreService();
//
//   Stream<User?> get authStateChanges => _auth.authStateChanges();
//
//   Future<UserModel?> signUpWithEmail(
//       String email,
//       String password,
//       String fullName,
//       ) async {
//     try {
//       UserCredential result = await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//
//       User? user = result.user;
//
//       if (user != null) {
//         // Send email verification
//         await user.sendEmailVerification();
//
//         // Create user model
//         final userModel = UserModel(
//           uid: user.uid,
//           email: email,
//           fullName: fullName,
//           createdAt: DateTime.now(),
//           isEmailVerified: false,
//         );
//
//         // Create user document in Firestore
//         await _firestoreService.createUser(userModel);
//
//         return userModel;
//       }
//       return null;
//     } catch (e) {
//       rethrow;
//     }
//   }
//
//   Future<UserModel?> signInWithEmail(String email, String password) async {
//     try {
//       UserCredential result = await _auth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//
//       User? user = result.user;
//
//       if (user != null) {
//         // Check email verification
//         await user.reload();
//         user = _auth.currentUser;
//
//         if (!user!.emailVerified) {
//           await _auth.signOut();
//           throw FirebaseAuthException(
//             code: 'email-not-verified',
//             message: 'Please verify your email before signing in.',
//           );
//         }
//
//         // Return user model directly since we don't have getUser method
//         return UserModel(
//           uid: user.uid,
//           email: user.email!,
//           fullName: user.displayName ?? 'User',
//           createdAt: DateTime.now(),
//           isEmailVerified: true,
//         );
//       }
//       return null;
//     } catch (e) {
//       rethrow;
//     }
//   }
//
//   Future<void> signOut() async {
//     await _auth.signOut();
//   }
//
//   Future<void> updateUserProfile(UserModel user) async {
//     await _firestoreService.updateUser(user);
//   }
// }
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import 'firestore_service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirestoreService _firestoreService = FirestoreService();

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<UserModel?> signUpWithEmail(
      String email,
      String password,
      String fullName,
      ) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      ).timeout(const Duration(seconds: 30));

      User? user = result.user;

      if (user != null) {
        // Update profile with display name
        await user.updateDisplayName(fullName);

        // Send email verification (but don't wait for it)
        user.sendEmailVerification();

        // Create user model
        final userModel = UserModel(
          uid: user.uid,
          email: email,
          fullName: fullName,
          createdAt: DateTime.now(),
          isEmailVerified: false,
        );

        // Create user document in Firestore
        await _firestoreService.createUser(userModel);

        return userModel;
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  Future<UserModel?> signInWithEmail(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      ).timeout(const Duration(seconds: 30));

      User? user = result.user;

      if (user != null) {
        await user.reload();
        user = _auth.currentUser;

        if (!user!.emailVerified) {
          await _auth.signOut();
          throw FirebaseAuthException(
            code: 'email-not-verified',
            message: 'Please verify your email before signing in.',
          );
        }

        return UserModel(
          uid: user.uid,
          email: user.email!,
          fullName: user.displayName ?? 'User',
          createdAt: DateTime.now(),
          isEmailVerified: true,
        );
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<void> updateUserProfile(UserModel user) async {
    await _firestoreService.updateUser(user);
  }
}