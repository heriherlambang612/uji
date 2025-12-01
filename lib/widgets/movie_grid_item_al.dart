import 'package:flutter/material.dart';
import '../models/movie_model_her.dart';

class MovieGridItemal extends StatelessWidget {
  final MovieModelHer movie;

  const MovieGridItemal({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Expanded(
          child: Hero(
            tag: movie.movieId,

            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),

              child: Image.network(
                movie.posterUrl,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),

        const SizedBox(height: 6),

        Text(
          movie.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,

          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),

        const SizedBox(height: 3),

        Row(
          children: [

            const Icon(Icons.star, size: 14, color: Colors.orange),

            const SizedBox(width: 3),

            Text(
              movie.rating.toString(),
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }
}
