import '../entities/actor_entity.dart';
import '../entities/movie_detail_entity.dart';
import '../repositories/movie_repository.dart';

class GetMovieDetailsUseCase {
  final MovieRepository repository;

  GetMovieDetailsUseCase(this.repository);

  Future<MovieDetailEntity> call(int movieId) async {
    return await repository.getMovieDetails(movieId);
  }
}

class GetMovieCreditsUseCase {
  final MovieRepository repository;

  GetMovieCreditsUseCase(this.repository);

  Future<List<ActorEntity>> call(int movieId) async {
    return await repository.getMovieCredits(movieId);
  }
}
