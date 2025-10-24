import 'package:duan/providers/app_state_provider.dart';
import 'package:duan/providers/auth_provider.dart';
import 'package:duan/screens/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppStarter extends StatefulWidget {
  const AppStarter({super.key});

  @override
  State<AppStarter> createState() => _AppStarterState();
}

class _AppStarterState extends State<AppStarter> {
  @override
  Widget build(BuildContext context) {
    return Consumer2<AppStateProvider, AuthProvider>(
      builder: (context, appState, auth, child) {
        if (!appState.isInitialized) {
          appState.initializeApp();
          auth.initializeAuth();
          return const Center(child: CircularProgressIndicator());
        }
        return const SplashScreen();
      },
    );
  }
}
