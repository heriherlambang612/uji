import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/movie_model_her.dart';

class MovieServiceHer {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<List<MovieModelHer>> getAllMovies() async {
    final result = await firestore.collection('movies').get();
    return result.docs.map((d) => MovieModelHer.fromMap(d.data())).toList();
  }

  Future<void> addMovie(MovieModelHer movie) async {
    await firestore.collection('movies').doc(movie.movieId).set(movie.toMap());
  }
}
