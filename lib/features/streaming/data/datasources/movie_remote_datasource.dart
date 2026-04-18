import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../models/actor_model.dart';
import '../models/movie_detail_model.dart';
import '../models/movie_model.dart';

abstract class MovieRemoteDataSource {
  Future<List<MovieModel>> getPopularMovies({int page = 1});
  Future<List<MovieModel>> getTopRatedMovies({int page = 1});
  Future<List<MovieModel>> getTrendingMovies({int page = 1});
  Future<MovieDetailModel> getMovieDetails(int movieId);
  Future<List<ActorModel>> getMovieCredits(int movieId);
}

class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  final DioClient dioClient;

  MovieRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<MovieModel>> getPopularMovies({int page = 1}) async {
    try {
      final response = await dioClient.get(
        ApiConstants.popularMovies,
        queryParameters: {'page': page},
      );
      final data = response.data as Map<String, dynamic>;
      final results = data['results'] as List<dynamic>;
      return results.map((json) => MovieModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<MovieModel>> getTopRatedMovies({int page = 1}) async {
    try {
      final response = await dioClient.get(
        ApiConstants.topRatedMovies,
        queryParameters: {'page': page},
      );
      final data = response.data as Map<String, dynamic>;
      final results = data['results'] as List<dynamic>;
      return results.map((json) => MovieModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<MovieModel>> getTrendingMovies({int page = 1}) async {
    try {
      final response = await dioClient.get(
        ApiConstants.trendingMovies,
        queryParameters: {'page': page},
      );
      final data = response.data as Map<String, dynamic>;
      final results = data['results'] as List<dynamic>;
      return results.map((json) => MovieModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<MovieDetailModel> getMovieDetails(int movieId) async {
    try {
      final response = await dioClient.get(ApiConstants.movieDetails(movieId));
      final data = response.data as Map<String, dynamic>;
      return MovieDetailModel.fromJson(data);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<ActorModel>> getMovieCredits(int movieId) async {
    try {
      final response = await dioClient.get(ApiConstants.movieCredits(movieId));
      final data = response.data as Map<String, dynamic>;
      final cast = data['cast'] as List<dynamic>;
      return cast.take(10).map((json) => ActorModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
