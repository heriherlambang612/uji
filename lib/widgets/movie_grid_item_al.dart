import 'package:flutter/material.dart';
import '../models/movie_model_al.dart';

class MovieGridItemal extends StatelessWidget {

  final MovieModelal movie;

  const MovieGridItemal({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Hero(
          tag: movie.movieId,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              movie.posterUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),

        const SizedBox(height: 6),

        Text(
          movie.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('⭐ ${movie.rating}'),
            Text('${movie.duration} m'),
          ],
        )

      ],
    );
  }
}
