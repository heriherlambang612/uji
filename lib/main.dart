import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'services/movie_service_her.dart';
import 'pages/home_page_al.dart';

import 'pages/login_her.dart';
import 'pages/register_her.dart';
import 'pages/profile_her.dart';
import 'pages/home_her.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const CineBookingal());
}

/// Test apakah backend berhasil fetch movie
Future<void> testMovies() async {
  final movies = await MovieServiceHer().getAllMovies();
  print("Jumlah film Firebase: ${movies.length}");
}

class CineBookingal extends StatelessWidget {
  const CineBookingal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CineBooking',

      // Gunakan initialRoute → halaman pertama adalah Login
      initialRoute: '/login',

      // Daftar route
      routes: {
        '/login': (context) => const LoginPageHer(),
        '/register': (context) => const RegisterPageHer(),
        '/homeHer': (context) => const HomeHer(),
        '/profile': (context) => const ProfileHer(),

        // halaman punya Husnul
        '/homeAl': (context) => HomePageal(),
      },
    );
  }
}
