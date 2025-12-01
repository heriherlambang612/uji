import 'package:flutter/material.dart';

class HomePageHer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Her")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, "/profile"),
          child: Text("Buka Profil"),
        ),
      ),
    );
  }
}
