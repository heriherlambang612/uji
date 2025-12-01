import 'package:flutter/material.dart';
import '../services/movie_service_her.dart';
import '../models/movie_model_her.dart';

class HomePageHer extends StatelessWidget {
  const HomePageHer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Her - Movie List")),

      body: FutureBuilder<List<MovieModelHer>>(
        future: MovieServiceHer().getAllMovies(),
        builder: (context, snapshot) {
          // Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Tidak ada data
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Tidak ada film ditemukan"));
          }

          final movies = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];

              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: Image.asset(
                    "assets/images/${movie.posterUrl}",
                    width: 60,
                    height: 90,
                    fit: BoxFit.cover,
                  ),
                  title: Text(movie.title),
                  subtitle: Text("Rating: ${movie.rating}"),
                  onTap: () {
                    Navigator.pushNamed(context, "/profile");
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
