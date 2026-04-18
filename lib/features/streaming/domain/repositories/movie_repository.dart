import '../../domain/entities/actor_entity.dart';
import '../../domain/entities/movie_detail_entity.dart';
import '../../domain/entities/movie_entity.dart';

abstract class MovieRepository {
  Future<List<MovieEntity>> getPopularMovies({int page = 1});
  Future<List<MovieEntity>> getTopRatedMovies({int page = 1});
  Future<List<MovieEntity>> getTrendingMovies({int page = 1});
  Future<MovieDetailEntity> getMovieDetails(int movieId);
  Future<List<ActorEntity>> getMovieCredits(int movieId);
}
