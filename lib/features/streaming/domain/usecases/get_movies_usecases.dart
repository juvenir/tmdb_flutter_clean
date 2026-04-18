import '../entities/movie_entity.dart';
import '../repositories/movie_repository.dart';

class GetPopularMoviesUseCase {
  final MovieRepository repository;

  GetPopularMoviesUseCase(this.repository);

  Future<List<MovieEntity>> call({int page = 1}) async {
    return await repository.getPopularMovies(page: page);
  }
}

class GetTopRatedMoviesUseCase {
  final MovieRepository repository;

  GetTopRatedMoviesUseCase(this.repository);

  Future<List<MovieEntity>> call({int page = 1}) async {
    return await repository.getTopRatedMovies(page: page);
  }
}

class GetTrendingMoviesUseCase {
  final MovieRepository repository;

  GetTrendingMoviesUseCase(this.repository);

  Future<List<MovieEntity>> call({int page = 1}) async {
    return await repository.getTrendingMovies(page: page);
  }
}
