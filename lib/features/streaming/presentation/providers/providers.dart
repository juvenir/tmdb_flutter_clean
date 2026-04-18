import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../data/datasources/movie_remote_datasource.dart';
import '../../data/repositories/movie_repository_impl.dart';
import '../../domain/repositories/movie_repository.dart';
import '../../domain/usecases/get_movie_details_usecases.dart';
import '../../domain/usecases/get_movies_usecases.dart';

final dioClientProvider = Provider<DioClient>((ref) {
  return DioClient();
});

final movieRemoteDataSourceProvider = Provider<MovieRemoteDataSource>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return MovieRemoteDataSourceImpl(dioClient: dioClient);
});

final movieRepositoryProvider = Provider<MovieRepository>((ref) {
  final remoteDataSource = ref.watch(movieRemoteDataSourceProvider);
  return MovieRepositoryImpl(remoteDataSource: remoteDataSource);
});

final getPopularMoviesUseCaseProvider = Provider<GetPopularMoviesUseCase>((
  ref,
) {
  final repository = ref.watch(movieRepositoryProvider);
  return GetPopularMoviesUseCase(repository);
});

final getTopRatedMoviesUseCaseProvider = Provider<GetTopRatedMoviesUseCase>((
  ref,
) {
  final repository = ref.watch(movieRepositoryProvider);
  return GetTopRatedMoviesUseCase(repository);
});

final getTrendingMoviesUseCaseProvider = Provider<GetTrendingMoviesUseCase>((
  ref,
) {
  final repository = ref.watch(movieRepositoryProvider);
  return GetTrendingMoviesUseCase(repository);
});

final getMovieDetailsUseCaseProvider = Provider<GetMovieDetailsUseCase>((ref) {
  final repository = ref.watch(movieRepositoryProvider);
  return GetMovieDetailsUseCase(repository);
});

final getMovieCreditsUseCaseProvider = Provider<GetMovieCreditsUseCase>((ref) {
  final repository = ref.watch(movieRepositoryProvider);
  return GetMovieCreditsUseCase(repository);
});
