import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'pages/home_page_al.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const CineBookingal());
}

class CineBookingal extends StatelessWidget {
  const CineBookingal({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'CineBooking',
      debugShowCheckedModeBanner: false,
      home: HomePageal(),
    );
  }
}
