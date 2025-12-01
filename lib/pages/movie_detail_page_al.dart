import 'package:flutter/material.dart';
import '../models/movie_model_her.dart';

class MovieDetailPageal extends StatelessWidget {
  final MovieModelHer movie;

  const MovieDetailPageal({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
      ),

      floatingActionButton: FloatingActionButton.extended(
        label: const Text("Book Ticket"),
        icon: const Icon(Icons.confirmation_number),
        onPressed: () {

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Seat Page belum di-implement (Anggota 3)"),
            ),
          );

        },
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Hero(
              tag: movie.movieId,

              child: Image.network(
                movie.posterUrl,
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    movie.title,

                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text("Rating: ${movie.rating} ⭐"),

                  Text("Duration: ${movie.duration} minutes"),

                  const SizedBox(height: 14),

                  Text(
                    "Harga dasar tiket: Rp ${movie.basePrice}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
