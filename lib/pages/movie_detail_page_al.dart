import 'package:flutter/material.dart';
import '../models/movie_model_al.dart';

class MovieDetailPageal extends StatelessWidget {

  final MovieModelal movie;

  const MovieDetailPageal({super.key, required this.movie});

  @override

  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
      ),

      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.event_seat),
        label: const Text("Book Ticket"),

        onPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SeatPlaceholderPageHusnul(movie: movie),
            ),
          );
        },
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Hero(
              tag: movie.movieId,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  movie.posterUrl,
                  height: 340,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              movie.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text('⭐ Rating: ${movie.rating}'),
            Text('⏱ Duration: ${movie.duration} minutes'),

            const SizedBox(height: 10),

            Text(
              'Base Price : Rp ${movie.basePrice}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    );

  }
}


// Placeholder Page
// Akan diganti oleh Modul Anggota 3
class SeatPlaceholderPageHusnul extends StatelessWidget {

  final MovieModelal movie;

  const SeatPlaceholderPageHusnul({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: const Text("Seat Selection")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Text("Movie : ${movie.title}"),
            Text("Base Price : Rp ${movie.basePrice}"),

            const SizedBox(height: 20),

            const Text("Seat Module by Anggota 3")
          ],
        ),
      ),

    );
  }
}
