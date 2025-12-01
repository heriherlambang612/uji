// lib/pages/register_her.dart
import 'package:flutter/material.dart';
import '../services/auth_service_her.dart';

class RegisterPageHer extends StatefulWidget {
  @override
  State<RegisterPageHer> createState() => _RegisterPageHerState();
}

class _RegisterPageHerState extends State<RegisterPageHer> {
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final usernameC = TextEditingController();

  String? error;

  bool validateEmail(String e) {
    return e.endsWith("@student.univ.ac.id");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Register CineBooking", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

            const SizedBox(height: 25),

            TextField(
              controller: emailC,
              decoration: InputDecoration(
                labelText: "Email @student.univ.ac.id",
                errorText: error,
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: usernameC,
              decoration: InputDecoration(
                labelText: "Username",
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
                if (!validateEmail(emailC.text)) {
                  setState(() => error = "Gunakan email kampus");
                  return;
                }

                try {
                  await AuthServiceHer().register(
                    emailC.text,
                    passC.text,
                    usernameC.text,
                  );
                  Navigator.pop(context);
                } catch (e) {
                  setState(() => error = "Gagal register");
                }
              },
              child: Text("Register"),
            ),
          ],
        ),
      ),
    );
  }
}
