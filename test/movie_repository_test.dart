import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/movie_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group("MovieRepository unit tests", () {
    test("loadMoviesFromAsset reads the bundled JSON menu", () async {
      final MovieRepository repository = MovieRepository();
      final List<Movie> movies = await repository.loadMoviesFromAsset();

      expect(movies.length, 2);
      expect(movies[0].id, "catch-me");
      expect(movies[1].id, "in-time");
      expect(repository.getMovies(), movies);
    });

    test("getMovieById returns matching movie when id exists", () async {
      final MovieRepository repository = MovieRepository();
      await repository.loadMoviesFromAsset();
      final Movie? movie = repository.getMovieById("catch-me");

      expect(movie, isNotNull);
      expect(movie?.title, "Catch Me If You Can");
    });

    test("getMovieById returns null when id does not exist", () async {
      final MovieRepository repository = MovieRepository();
      await repository.loadMoviesFromAsset();
      final Movie? movie = repository.getMovieById("non-existent");

      expect(movie, isNull);
    });
  });
}
