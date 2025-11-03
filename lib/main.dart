import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

// Services
import 'services/auth_service.dart';
import 'services/firestore_service.dart';

// Providers
import 'providers/auth_provider.dart';
import 'providers/book_provider.dart';
import 'providers/swap_provider.dart';
import 'providers/chat_provider.dart';

// Screens
import 'screens/auth/login_screen.dart';
import 'screens/main_app/main_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => AuthService()),
        Provider(create: (_) => FirestoreService()),
        ChangeNotifierProvider(
          create: (context) => AuthProvider(
            context.read<AuthService>(),
          )..initialize(),
        ),
        ChangeNotifierProxyProvider<AuthProvider, BookProvider>(
          create: (context) => BookProvider(
            context.read<FirestoreService>(),
          ),
          update: (context, authProvider, bookProvider) {
            if (authProvider.user != null) {
              bookProvider?.initialize(authProvider.user!.uid);
            }
            return bookProvider!;
          },
        ),
        ChangeNotifierProxyProvider<AuthProvider, SwapProvider>(
          create: (context) => SwapProvider(
            context.read<FirestoreService>(),
          ),
          update: (context, authProvider, swapProvider) {
            if (authProvider.user != null) {
              swapProvider?.initialize(authProvider.user!.uid);
            }
            return swapProvider!;
          },
        ),
        ChangeNotifierProxyProvider<AuthProvider, ChatProvider>(
          create: (context) => ChatProvider(
            context.read<FirestoreService>(),
          ),
          update: (context, authProvider, chatProvider) {
            if (authProvider.user != null) {
              chatProvider?.initialize(authProvider.user!.uid);
            }
            return chatProvider!;
          },
        ),
      ],
      child: MaterialApp(
        title: 'BookSwap',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const AuthWrapper(),
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    if (authProvider.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return authProvider.user != null ? const MainApp() : const LoginScreen();
  }
}