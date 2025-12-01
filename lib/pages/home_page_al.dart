import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/movie_model_al.dart';
import '../widgets/movie_grid_item_al.dart';
import 'movie_detail_page_al.dart';

class HomePageal extends StatelessWidget {
  const HomePageal({super.key});

  Stream<List<MovieModelal>> fetchMoviesal() {
    return FirebaseFirestore.instance
        .collection('movies')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return MovieModelal.fromMap(doc.data());
          }).toList();
        });
  }

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;
    final gridCount = screenWidth > 400 ? 3 : 2;

    return Scaffold(
      appBar: AppBar(
        title: const Text('CineBooking'),
        centerTitle: true,
      ),

      body: StreamBuilder<List<MovieModelal>>(
        stream: fetchMoviesal(),
        builder: (context, snapshot){

          if(!snapshot.hasData){
            return const Center(child: CircularProgressIndicator());
          }

          final movies = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(10),
            child: GridView.builder(

              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: gridCount,
                childAspectRatio: 0.62,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),

              itemCount: movies.length,

              itemBuilder: (context, index){
                return GestureDetector(
                    onTap: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                            MovieDetailPageal(movie: movies[index]),
                        ),
                      );
                    },

                    child: MovieGridItemal(
                      movie: movies[index],
                    )
                );
              },
            ),
          );
        },
      ),
    );
  }
}
