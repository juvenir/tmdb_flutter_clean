import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/actor_entity.dart';
import '../../domain/entities/movie_detail_entity.dart';
import '../providers/providers.dart';

class MovieDetailState {
  final MovieDetailEntity? movie;
  final List<ActorEntity> actors;
  final bool isLoading;
  final String? error;

  const MovieDetailState({
    this.movie,
    this.actors = const [],
    this.isLoading = false,
    this.error,
  });

  MovieDetailState copyWith({
    MovieDetailEntity? movie,
    List<ActorEntity>? actors,
    bool? isLoading,
    String? error,
  }) {
    return MovieDetailState(
      movie: movie ?? this.movie,
      actors: actors ?? this.actors,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class MovieDetailViewModel extends StateNotifier<MovieDetailState> {
  final Ref ref;
  final int movieId;

  MovieDetailViewModel(this.ref, this.movieId)
    : super(const MovieDetailState()) {
    loadMovieDetails();
  }

  Future<void> loadMovieDetails() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final detailsUseCase = ref.read(getMovieDetailsUseCaseProvider);
      final creditsUseCase = ref.read(getMovieCreditsUseCaseProvider);

      final results = await Future.wait([
        detailsUseCase(movieId),
        creditsUseCase(movieId),
      ]);

      state = state.copyWith(
        movie: results[0] as MovieDetailEntity,
        actors: results[1] as List<ActorEntity>,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final movieDetailViewModelProvider =
    StateNotifierProvider.family<MovieDetailViewModel, MovieDetailState, int>((
      ref,
      movieId,
    ) {
      return MovieDetailViewModel(ref, movieId);
    });
