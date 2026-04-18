import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tmdb_flutter/core/theme/app_colors.dart';
import 'package:tmdb_flutter/features/streaming/presentation/viewmodels/home_viewmodel.dart';
import 'package:tmdb_flutter/features/streaming/presentation/widgets/banner_carousel.dart';
import 'package:tmdb_flutter/features/streaming/presentation/widgets/loading_widget.dart';
import 'package:tmdb_flutter/features/streaming/presentation/widgets/movie_card.dart';
import 'package:tmdb_flutter/features/streaming/presentation/widgets/section_title.dart';
import 'movie_detail_page.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeViewModelProvider);

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: SafeArea(
        child: state.isLoading && state.trendingMovies.isEmpty
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.accent),
              )
            : state.error != null && state.trendingMovies.isEmpty
            ? _buildErrorWidget(context, state.error!, ref)
            : RefreshIndicator(
                onRefresh: () async {
                  ref.read(homeViewModelProvider.notifier).loadMovies();
                },
                color: AppColors.accent,
                backgroundColor: AppColors.cardBackground,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      if (state.trendingMovies.isEmpty)
                        const BannerLoading()
                      else
                        BannerCarousel(
                          movies: state.trendingMovies,
                          onMovieTap: (movie) =>
                              _navigateToDetail(context, movie.id),
                        ),
                      const SizedBox(height: 16),
                      const SectionTitle(title: 'Populares'),
                      _buildMovieCarousel(
                        state.isLoading,
                        state.popularMovies,
                        (movie) => _navigateToDetail(context, movie.id),
                      ),
                      const SizedBox(height: 8),
                      const SectionTitle(title: 'Mais Avaliados'),
                      _buildMovieCarousel(
                        state.isLoading,
                        state.topRatedMovies,
                        (movie) => _navigateToDetail(context, movie.id),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildErrorWidget(BuildContext context, String error, WidgetRef ref) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: AppColors.error, size: 64),
            const SizedBox(height: 16),
            const Text(
              'Algo deu errado',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () =>
                  ref.read(homeViewModelProvider.notifier).loadMovies(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
              ),
              child: const Text('Tentar novamente'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMovieCarousel(
    bool isLoading,
    List movies,
    Function(dynamic) onTap,
  ) {
    if (isLoading) {
      return SizedBox(
        height: 246,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: 5,
          itemBuilder: (context, index) => const Padding(
            padding: EdgeInsets.only(right: 10),
            child: MovieCardLoading(),
          ),
        ),
      );
    }

    return SizedBox(
      height: 251,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: MovieCard(
              movieId: movie.id,
              posterPath: movie.posterPath,
              title: movie.title,
              voteAverage: movie.voteAverage,
              onTap: () => onTap(movie),
            ),
          );
        },
      ),
    );
  }

  void _navigateToDetail(BuildContext context, int movieId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MovieDetailPage(movieId: movieId),
      ),
    );
  }
}
