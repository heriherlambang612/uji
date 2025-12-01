// lib/pages/login_her.dart
import 'package:flutter/material.dart';
import '../services/auth_service_her.dart';

class LoginPageHer extends StatefulWidget {
  @override
  State<LoginPageHer> createState() => _LoginPageHerState();
}

class _LoginPageHerState extends State<LoginPageHer> {
  final emailC = TextEditingController();
  final passC = TextEditingController();

  bool isError = false;
  String errorMsg = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Login CineBooking", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

            const SizedBox(height: 25),

            TextField(
              controller: emailC,
              decoration: InputDecoration(
                labelText: "Email",
                errorText: isError ? errorMsg : null,
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: passC,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                try {
                  await AuthServiceHer().login(emailC.text, passC.text);
                  Navigator.pushReplacementNamed(context, "/home");
                } catch (e) {
                  setState(() {
                    isError = true;
                    errorMsg = "Email atau password salah";
                  });
                }
              },
              child: Text("Login"),
            ),

            TextButton(
              onPressed: () => Navigator.pushNamed(context, "/register"),
              child: Text("Belum punya akun? Register"),
            ),
          ],
        ),
      ),
    );
  }
}
