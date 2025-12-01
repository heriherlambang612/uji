import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'services/movie_service_her.dart';

import 'pages/login_her.dart';
import 'pages/register_her.dart';
import 'pages/profile_her.dart';
import 'pages/home_her.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await testMovies();

  runApp(const CineBooking());
}

Future<void> testMovies() async {
  final movies = await MovieServiceHer().getAllMovies();
  print("Jumlah film: ${movies.length}");
}

class CineBooking extends StatelessWidget {
  const CineBooking({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CineBooking',
      debugShowCheckedModeBanner: false,
      initialRoute: "/login",
      home: Scaffold(
        body: Center(
          child: Text(
            "Firebase Backend Ready (Her)",
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
