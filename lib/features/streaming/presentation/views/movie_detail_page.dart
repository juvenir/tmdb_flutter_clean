import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tmdb_flutter/core/constants/api_constants.dart';
import 'package:tmdb_flutter/core/theme/app_colors.dart';
import 'package:tmdb_flutter/features/streaming/presentation/viewmodels/movie_detail_viewmodel.dart';
import 'package:tmdb_flutter/features/streaming/presentation/widgets/actor_card.dart';
import 'package:tmdb_flutter/features/streaming/presentation/widgets/custom_button.dart';
import 'package:tmdb_flutter/features/streaming/presentation/widgets/loading_widget.dart';
import 'package:tmdb_flutter/features/streaming/presentation/views/player_page.dart';

class MovieDetailPage extends ConsumerWidget {
  final int movieId;

  const MovieDetailPage({super.key, required this.movieId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(movieDetailViewModelProvider(movieId));

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: state.isLoading && state.movie == null
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.accent),
            )
          : state.error != null && state.movie == null
          ? _buildErrorWidget(context, state.error!, ref)
          : CustomScrollView(
              slivers: [
                _buildAppBar(context, state),
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildMovieInfo(context, state),
                      const SizedBox(height: 16),
                      _buildOverview(state),
                      const SizedBox(height: 24),
                      _buildCastSection(state),
                      const SizedBox(height: 24),
                      _buildWatchButton(context),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildAppBar(BuildContext context, MovieDetailState state) {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      backgroundColor: AppColors.primaryBackground,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black54,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: state.movie?.backdropPath != null
            ? Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: ApiConstants.getBackdropPath(
                      state.movie!.backdropPath,
                    ),
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        Container(color: AppColors.cardBackground),
                    errorWidget: (context, url, error) =>
                        Container(color: AppColors.cardBackground),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.7),
                          AppColors.primaryBackground,
                        ],
                      ),
                    ),
                  ),
                ],
              )
            : Container(color: AppColors.cardBackground),
      ),
    );
  }

  Widget _buildMovieInfo(BuildContext context, MovieDetailState state) {
    if (state.movie == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            state.movie!.title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, color: Colors.white, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      state.movie!.voteAverage.toStringAsFixed(1),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              if (state.movie!.releaseDate != null)
                Text(
                  state.movie!.releaseDate!.split('-').first,
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              if (state.movie!.runtime != null) ...[
                const SizedBox(width: 12),
                Text(
                  '${state.movie!.runtime} min',
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: state.movie!.genres.map((genre) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  genre,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildOverview(MovieDetailState state) {
    if (state.movie?.overview == null || state.movie!.overview!.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          'Sem sinopse disponível',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sinopse',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            state.movie!.overview!,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCastSection(MovieDetailState state) {
    if (state.actors.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Elenco',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 130,
          child: state.isLoading
              ? ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: 5,
                  itemBuilder: (context, index) => const ActorCardLoading(),
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: state.actors.length,
                  itemBuilder: (context, index) =>
                      ActorCard(actor: state.actors[index]),
                ),
        ),
      ],
    );
  }

  Widget _buildWatchButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
      child: CustomButton(
        text: 'Assistir',
        icon: Icons.play_arrow,
        width: double.infinity,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PlayerPage()),
          );
        },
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
              onPressed: () => ref
                  .read(movieDetailViewModelProvider(movieId).notifier)
                  .loadMovieDetails(),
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
}
