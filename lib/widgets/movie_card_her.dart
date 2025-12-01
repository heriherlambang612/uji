import 'package:flutter/material.dart';
import '../models/movie_model_her.dart';

class MovieCardHer extends StatelessWidget {
  final MovieModelHer movie;

  const MovieCardHer({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            // Poster dari assets/images/
            Image.asset(
              "assets/images/${movie.posterUrl}",
              width: 100,
              height: 150,
              fit: BoxFit.cover,
            ),

            const SizedBox(width: 12),

            // Judul dan rating
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text("Rating: ${movie.rating}"),
                  Text("Durasi: ${movie.duration} menit"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
