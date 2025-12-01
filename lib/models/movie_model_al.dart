class MovieModelal {

  final String movieId;
  final String title;
  final String posterUrl;
  final int basePrice;
  final double rating;
  final int duration;

  MovieModelal({
    required this.movieId,
    required this.title,
    required this.posterUrl,
    required this.basePrice,
    required this.rating,
    required this.duration,
  });

  factory MovieModelal.fromMap(Map<String, dynamic> map) {
    return MovieModelal(
      movieId: map['movie_id'],
      title: map['title'],
      posterUrl: map['poster_url'],
      basePrice: map['base_price'],
      rating: map['rating'].toDouble(),
      duration: map['duration'],
    );
  }
}
