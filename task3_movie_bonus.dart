class Movie {
  String title;
  String studio;
  String rating;

  Movie({required this.title, required this.studio, this.rating = "PG"});

  static List<Movie> getPG(List<Movie> movies) {
    List<Movie> res = [];
    for (var m in movies) {
      if (m.rating.contains("PG")) {
        res.add(m);
      }
    }
    return res;
  }
}

void main() {
  Movie m1 = Movie(title: "Casino Royale", studio: "Eon Productions", rating: "PG13");
  Movie m2 = Movie(title: "Finding Nemo", studio: "Pixar");
  Movie m3 = Movie(title: "Joker", studio: "Warner Bros", rating: "R");

  List<Movie> movies = [m1, m2, m3];
  List<Movie> pgList = Movie.getPG(movies);

  for (var m in pgList) {
    print("${m.title} - ${m.rating}");
  }
}
