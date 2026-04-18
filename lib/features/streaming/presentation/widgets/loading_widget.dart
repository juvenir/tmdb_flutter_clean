import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/theme/app_colors.dart';

class LoadingWidget extends StatelessWidget {
  final double? width;
  final double? height;
  final double borderRadius;

  const LoadingWidget({
    super.key,
    this.width,
    this.height,
    this.borderRadius = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerBase,
      highlightColor: AppColors.shimmerHighlight,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.shimmerBase,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

class MovieCardLoading extends StatelessWidget {
  const MovieCardLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 110,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const LoadingWidget(width: 110, height: 165, borderRadius: 8),
          const SizedBox(height: 6),
          LoadingWidget(width: 100, height: 14, borderRadius: 4),
          const SizedBox(height: 2),
          LoadingWidget(width: 60, height: 12, borderRadius: 4),
        ],
      ),
    );
  }
}

class BannerLoading extends StatelessWidget {
  const BannerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4),
      child: LoadingWidget(
        width: double.infinity,
        height: 220,
        borderRadius: 12,
      ),
    );
  }
}

class ActorCardLoading extends StatelessWidget {
  const ActorCardLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          const LoadingWidget(width: 64, height: 64, borderRadius: 32),
          const SizedBox(height: 8),
          LoadingWidget(width: 60, height: 12, borderRadius: 4),
        ],
      ),
    );
  }
}
