import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/movie_model_her.dart';
import '../widgets/movie_grid_item_al.dart';
import 'movie_detail_page_al.dart';

class HomePageal extends StatelessWidget {
  const HomePageal({super.key});

  Stream<List<MovieModelHer>> fetchMovies() {
    return FirebaseFirestore.instance
        .collection('movies')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return MovieModelHer.fromMap(doc.data());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final gridCount = width >= 450 ? 3 : 2;

    return Scaffold(
      appBar: AppBar(
        title: const Text("CineBooking"),
        centerTitle: true,
      ),

      body: StreamBuilder<List<MovieModelHer>>(
        stream: fetchMovies(),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Data film kosong"));
          }

          final movies = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(10),
            child: GridView.builder(

              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: gridCount,
                childAspectRatio: 0.62,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),

              itemCount: movies.length,

              itemBuilder: (context, index) {
                final movie = movies[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MovieDetailPageal(movie: movie),
                      ),
                    );
                  },

                  child: MovieGridItemal(movie: movie),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
