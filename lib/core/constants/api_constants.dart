class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p';

  static const String apiKey = 'YOUR_TMDB_API_KEY';

  static const String popularMovies = '/movie/popular';
  static const String topRatedMovies = '/movie/top_rated';
  static const String trendingMovies = '/trending/movie/week';

  static String movieDetails(int movieId) => '/movie/$movieId';
  static String movieCredits(int movieId) => '/movie/$movieId/credits';

  static String getPosterPath(String? path) {
    if (path == null || path.isEmpty) return '';
    return '$imageBaseUrl/w500$path';
  }

  static String getBackdropPath(String? path) {
    if (path == null || path.isEmpty) return '';
    return '$imageBaseUrl/w780$path';
  }

  static String getProfilePath(String? path) {
    if (path == null || path.isEmpty) return '';
    return '$imageBaseUrl/w185$path';
  }
}
