import 'dart:convert';

import 'package:example/core/helpers.dart';
import 'package:example/feature/search/widgets/movie_search_result_widget.dart';
import 'package:example/feature/search/widgets/no_search_result_widget.dart';
import 'package:flutter/material.dart';
import 'package:global_search_bar/global_search_bar.dart';
import 'package:http/http.dart' as http;

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final GlobalSearchController _searchController = GlobalSearchController();

  // States managed by the package callbacks
  bool _isLoading = false;
  bool _hasError = false;
  List<Movie> _movies = [];

  // Fetching movies from the API
  Future<List<Movie>> _fetchMovies(String query) async {
    final url = Uri.https(
      MoviesApiConstants.baseUrl,
      MoviesApiConstants.searchMoviesPath,
      {"api_key": MoviesApiConstants.apiKey, "query": query},
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data["results"];
      return results.map((e) => Movie.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load movies");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.backgroundColor,
      body: Column(
        children: [
          // Custom Header with the Search Bar
          Container(
            padding: const EdgeInsets.only(
              top: 60,
              left: 24,
              right: 24,
              bottom: 30,
            ),
            decoration: const BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                const Text(
                  AppStrings.packageName,
                  style: TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    fontFamily: "BrunoAceSC",
                  ),
                ),
                const SizedBox(height: 24),

                // THE GLOBAL SEARCH BAR PACKAGE
                GlobalSearchBar<Movie>(
                  controller: _searchController,
                  debounceDuration: const Duration(milliseconds: 600),
                  searchCallback: _fetchMovies,

                  // Receiving states
                  onLoading: (isLoading) => setState(() {
                    _isLoading = isLoading;
                    _hasError = false;
                  }),
                  onResults: (results) => setState(() => _movies = results),
                  onError: (error) => setState(() => _hasError = true),

                  // UI Customization
                  cursorColor: AppColors.primaryColor,
                  textStyle: const TextStyle(
                    color: AppColors.textDarkColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  inputDecoration: InputDecoration(
                    fillColor: AppColors.whiteColor,
                    filled: true,
                    hintText: "Search...",
                    hintStyle: TextStyle(
                      fontFamily: "BrunoAceSC",
                      color: Colors.black,
                      fontSize: 14,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.black,
                      size: 22,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 16.0,
                      horizontal: 20.0,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        30.0,
                      ), // Rounded pill shape
                      borderSide: BorderSide.none,
                    ),
                  ),

                  // History disabled
                  enableHistory: false,
                ),
                //
              ],
            ),
          ),

          // THE RESULTS AREA
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _buildResultsArea(),
            ),
          ),
          //
        ],
      ),
    );
  }

  Widget _buildResultsArea() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primaryColor),
      );
    }

    if (_hasError || (_movies.isEmpty && _searchController.query.isNotEmpty)) {
      return const NoSearchResultsWidget();
    }

    if (_movies.isEmpty) {
      return const SizedBox.shrink();
    }

    final validMovies = _movies.where((m) => m.posterPath.isNotEmpty).toList();

    return ListView.separated(
      padding: const EdgeInsets.only(top: 24, bottom: 24),
      itemCount: validMovies.length,
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final movie = validMovies[index];
        return MovieSearchResultWidget(
          title: movie.title,
          posterPath: movie.posterPath,
          rateValue: movie.voteAverage,
          releaseDate: movie.releaseDate,
          searchQuery: _searchController.query,
          onTap: () {},
        );
      },
    );
  }
}
