import 'package:example/core/helpers.dart';
import 'package:example/feature/search/widgets/search_details_widget.dart';
import 'package:flutter/material.dart';

class MovieSearchResultWidget extends StatelessWidget {
  final String? posterPath;
  final String? title;
  final double? rateValue;
  final String? releaseDate;
  final String searchQuery;
  final VoidCallback onTap;

  const MovieSearchResultWidget({
    super.key,
    required this.posterPath,
    required this.rateValue,
    required this.title,
    required this.releaseDate,
    required this.searchQuery,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Poster
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                (posterPath != null && posterPath!.isNotEmpty)
                    ? '${MoviesApiConstants.imagePath}$posterPath'
                    : 'https://www.prokerala.com/movies/assets/img/no-poster.png',
                width: 80,
                height: 110,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 80,
                  height: 110,
                  color: AppColors.backgroundColor,
                  child: const Icon(
                    Icons.error,
                    color: AppColors.searchGreyColor,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Details
            Expanded(
              child: SearchDetailsWidget(
                title: title,
                rateValue: rateValue,
                releaseDate: releaseDate,
                searchQuery: searchQuery,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
