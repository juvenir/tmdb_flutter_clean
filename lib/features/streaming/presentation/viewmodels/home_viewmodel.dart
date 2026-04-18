import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/movie_entity.dart';
import '../providers/providers.dart';

class HomeState {
  final List<MovieEntity> popularMovies;
  final List<MovieEntity> topRatedMovies;
  final List<MovieEntity> trendingMovies;
  final bool isLoading;
  final String? error;

  const HomeState({
    this.popularMovies = const [],
    this.topRatedMovies = const [],
    this.trendingMovies = const [],
    this.isLoading = false,
    this.error,
  });

  HomeState copyWith({
    List<MovieEntity>? popularMovies,
    List<MovieEntity>? topRatedMovies,
    List<MovieEntity>? trendingMovies,
    bool? isLoading,
    String? error,
  }) {
    return HomeState(
      popularMovies: popularMovies ?? this.popularMovies,
      topRatedMovies: topRatedMovies ?? this.topRatedMovies,
      trendingMovies: trendingMovies ?? this.trendingMovies,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class HomeViewModel extends StateNotifier<HomeState> {
  final Ref ref;

  HomeViewModel(this.ref) : super(const HomeState()) {
    loadMovies();
  }

  Future<void> loadMovies() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final popularUseCase = ref.read(getPopularMoviesUseCaseProvider);
      final topRatedUseCase = ref.read(getTopRatedMoviesUseCaseProvider);
      final trendingUseCase = ref.read(getTrendingMoviesUseCaseProvider);

      final results = await Future.wait([
        popularUseCase(),
        topRatedUseCase(),
        trendingUseCase(),
      ]);

      state = state.copyWith(
        popularMovies: results[0],
        topRatedMovies: results[1],
        trendingMovies: results[2],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final homeViewModelProvider = StateNotifierProvider<HomeViewModel, HomeState>((
  ref,
) {
  return HomeViewModel(ref);
});
