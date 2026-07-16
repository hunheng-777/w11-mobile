import 'package:flutter/material.dart';
import 'auth_screen.dart';
import 'scores_screen.dart';

enum AuthState { logOut, logIn }

class AppScreen extends StatefulWidget {
  const AppScreen({super.key});

  @override
  State<AppScreen> createState() => _AppScreenState();
}

class _AppScreenState extends State<AppScreen> {
  AuthState state = AuthState.logOut;
  void onLogin() {
    setState(() {
      state = AuthState.logIn;
    });
  }

  void onLogout() {
    setState(() {
      state = AuthState.logOut;
    });
  }

  Widget get content {
    // if logged in -> Display ScoresScreen
    if (state == AuthState.logIn) {
      return ScoresScreen(onLogout: onLogout);
    }

    // otherwise -> DisplayAuthScreen
    return AuthScreen(onLogin: onLogin);
  }

  @override
  Widget build(BuildContext context) {
    return content;
  }
}
