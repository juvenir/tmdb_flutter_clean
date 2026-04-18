# TMDB Flutter - Movie Streaming App Specification

## 1. Project Overview
- **Project Name**: tmdb_flutter
- **Type**: Movie Streaming Application (Netflix-like)
- **Core Functionality**: Browse movies from TMDB API, view details with cast, and play video content
- **Target Users**: Movie enthusiasts who want to discover and watch movies
- **API**: The Movie Database (TMDB) API v3

---

## 2. Technology Stack & Choices

### Framework & Language
- Flutter 3.41.x
- Dart 3.11.x

### Key Libraries/Dependencies
- **State Management**: flutter_riverpod (^2.5.1)
- **HTTP Client**: dio (^5.4.0)
- **Video Player**: video_player (^2.8.2)
- **Carousel**: carousel_slider (^5.0.0)
- **Cached Images**: cached_network_image (^3.3.1)
- **Shimmer**: shimmer (^3.0.0)

### Architecture Pattern
- Clean Architecture (3-layer: Data, Domain, Presentation)
- MVVM (Model-View-ViewModel)
- Repository Pattern

---

## 3. Feature List

### Core Features
1. **Home Screen**
   - Trending movies banner carousel with auto-play and dot indicators
   - "Popular Movies" horizontal carousel
   - "Top Rated Movies" horizontal carousel
   - Movie cards with poster and title

2. **Movie Details Screen**
   - Backdrop image header
   - Movie title, overview, rating
   - Cast/Actors horizontal list with photos
   - "Watch" button to play video

3. **Video Player Screen**
   - Full-screen video playback
   - Sample video from Google CDN

### Technical Features
4. **API Integration**
   - Dio HTTP client with interceptor for API key
   - TMDB API endpoints: popular, top_rated, trending, details, credits
   - Image base URL helper

5. **Error Handling**
   - Custom exceptions and failure classes
   - Error state handling in UI
   - Loading states with shimmer effect

6. **Reusable Components**
   - MovieCard widget
   - BannerCarousel widget
   - ActorCard widget
   - SectionTitle widget
   - CustomButton widget
   - LoadingWidget (shimmer)

---

## 4. UI/UX Design Direction

### Overall Visual Style
- Dark theme (Netflix-inspired)
- Modern, clean streaming interface
- Rounded corners throughout
- Smooth animations

### Color Scheme
- Primary Background: #1A1A1A (Dark)
- Secondary Background: #242424 (Card background)
- Accent Color: #E50914 (Red - Netflix-like)
- Text Primary: #FFFFFF
- Text Secondary: #B3B3B3

### Layout Approach
- Single-page navigation with stack navigation
- Home: Vertical scroll with horizontal carousels
- Details: Scrollable with fixed background
- Player: Full-screen overlay

### Key UI Components
- Banner: 16:9 aspect ratio, gradient overlay
- Movie Cards: 2:3 aspect ratio posters
- Actor Cards: Circular or rounded square photos
- Buttons: Rounded, filled accent color

---

## 5. API Endpoints

### Base Configuration
- Base URL: `https://api.themoviedb.org/3`
- Image Base URL: `https://image.tmdb.org/t/p/w500`
- Auth: API Key in query parameter

### Endpoints Used
1. `GET /movie/popular` - Popular movies
2. `GET /movie/top_rated` - Top rated movies
3. `GET /trending/movie/week` - Trending this week
4. `GET /movie/{movie_id}` - Movie details
5. `GET /movie/{movie_id}/credits` - Movie cast

---

## 6. Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   ├── api_constants.dart
│   │   └── app_strings.dart
│   ├── theme/
│   │   ├── app_colors.dart
│   │   └── app_theme.dart
│   ├── network/
│   │   ├── dio_client.dart
│   │   └── api_interceptor.dart
│   └── error/
│       ├── exceptions.dart
│       └── failures.dart
├── features/
│   └── streaming/
│       ├── data/
│       │   ├── models/
│       │   ├── datasources/
│       │   └── repositories/
│       ├── domain/
│       │   ├── entities/
│       │   ├── repositories/
│       │   └── usecases/
│       └── presentation/
│           ├── viewmodels/
│           ├── views/
│           └── widgets/
└── main.dart
```