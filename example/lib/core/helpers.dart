import 'dart:ui';

import 'package:flutter/material.dart';

/// App Colors
class AppColors {
  static const Color primaryColor = Color(0XFF096DCA);
  static const Color backgroundColor = Color(0xFFF5F6FA);
  static const Color whiteColor = Color(0xFFFFFFFF);
  static const Color textDarkColor = Color(0xFF242A32);
  static const Color orangeColor = Color(0xFFFF8700);
  static const Color searchGreyColor = Color(0xff67686D);
}

class AppStrings {
  static const packageName = "Global Search Bar";
  static const unKnownValue = "N/A";
  static const genere = "Action";
  static const defultMinutes = "120m";
  static const noSearchResultFound = "No Results Found";
  static const watchListEmptySubtitle = "Try searching for another movie";
}

abstract class MoviesApiConstants {
  static const String apiKey = "9d7f94be913eddf2db40e317d2f12f36";
  static const String baseUrl = "api.themoviedb.org";
  static const String searchMoviesPath = "/3/search/movie";
  static const String imagePath = "https://image.tmdb.org/t/p/w500";
}

// Movie MODEL
class Movie {
  final int id;
  final String title;
  final String posterPath;
  final double voteAverage;
  final String releaseDate;

  Movie({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.voteAverage,
    required this.releaseDate,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json["id"] ?? 0,
      title: json["title"] ?? "Unknown",
      posterPath: json["poster_path"] ?? "",
      voteAverage: (json["vote_average"] ?? 0).toDouble(),
      releaseDate: json["release_date"] ?? "",
    );
  }
}
