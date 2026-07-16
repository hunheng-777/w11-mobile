import 'dart:ffi';

import 'package:flutter/material.dart';

import '../data/services/auth_service.dart';
import 'theme.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, required this.onLogin});

  final VoidCallback onLogin;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  String? errorMessage;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void onLoginPressed() async {
    // Wrap all the code with a try/catch on AuthException: if exception, disaplyer error with the exception

    // Get the name + password from controllers
    final String name = nameController.text;
    final String password = passwordController.text;
    // Validate the name+password => if empty display error :  "Name and password shall be entered"
    if (name.isEmpty || password.isEmpty) {
      setState(() {
        errorMessage = "Name and password should not empty";
      });
      if (password.length < 6) {
        setState(() {
          errorMessage = "Password must be at least 6 characters";
        });
        int upperCaseCount = 0;
        int specialCount = 0;
        String upperLetters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
        String special = "!@#\$%^&*";

        if (!name.contains("@")) {
          setState(() {
            errorMessage = "Email must contain @";
          });
        }

        // Must contain .
        if (!name.contains(".")) {
          setState(() {
            errorMessage = "Email must contain (.)";
          });
        }
        for (int i = 0; i < password.length; i++) {
          String ch = password[i];

          if (upperLetters.contains(ch)) {
            upperCaseCount++;
          }

          if (special.contains(ch)) {
            specialCount++;
          }
        }

        if (upperCaseCount < 2) {
          setState(() {
            errorMessage = "Need at least 2 uppercase letters";
          });
          if (specialCount < 2) {
            setState(() {
              errorMessage = "Need at least 2 special characters";
            });
          }
        }
      }
    }
    // Call AuthenticationService instance to login
    try {
      AuthenticationService service = AuthenticationService();

      await service.login(name: name, password: password);
      // Iff success, notify the parent (use the callback) and refresh the state
      setState(() {
        errorMessage = null;
      });

      widget.onLogin();
      // If failure disaply the error and refresh
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            const SizedBox(height: 20),

            // Login image
            Image.asset("assets/ex3/login.png", height: 250),

            const SizedBox(height: 40),

            // Username
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Username",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 20),

            // Password
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
            ),

            const SizedBox(height: 30),

            // Login button
            GestureDetector(
              onTap: onLoginPressed,
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.mainColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Center(
                    child: Text("LOGIN", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),
            ),

            if (errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Center(
                  child: Text(
                    errorMessage!,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
