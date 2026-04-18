import '../datasources/movie_remote_datasource.dart';
import '../../domain/entities/actor_entity.dart';
import '../../domain/entities/movie_detail_entity.dart';
import '../../domain/entities/movie_entity.dart';
import '../../domain/repositories/movie_repository.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remoteDataSource;

  MovieRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<MovieEntity>> getPopularMovies({int page = 1}) async {
    return await remoteDataSource.getPopularMovies(page: page);
  }

  @override
  Future<List<MovieEntity>> getTopRatedMovies({int page = 1}) async {
    return await remoteDataSource.getTopRatedMovies(page: page);
  }

  @override
  Future<List<MovieEntity>> getTrendingMovies({int page = 1}) async {
    return await remoteDataSource.getTrendingMovies(page: page);
  }

  @override
  Future<MovieDetailEntity> getMovieDetails(int movieId) async {
    return await remoteDataSource.getMovieDetails(movieId);
  }

  @override
  Future<List<ActorEntity>> getMovieCredits(int movieId) async {
    return await remoteDataSource.getMovieCredits(movieId);
  }
}
