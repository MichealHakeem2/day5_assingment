class Movie {
  String title;
  String studio;
  String rating;

  Movie(this.title, this.studio, this.rating);
  Movie.defaultRating(this.title, this.studio) : rating = "PG";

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
  Movie m1 = Movie("Casino Royale", "Eon Productions", "PG13");
  Movie m2 = Movie.defaultRating("Finding Nemo", "Pixar");
  Movie m3 = Movie("Joker", "Warner Bros", "R");

  List<Movie> movies = [m1, m2, m3];
  List<Movie> pgList = Movie.getPG(movies);

  for (var m in pgList) {
    print("${m.title} - ${m.rating}");
  }
}
