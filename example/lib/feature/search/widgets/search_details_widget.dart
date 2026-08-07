import 'package:example/core/helpers.dart';
import 'package:flutter/material.dart';
import 'package:global_search_bar/global_search_bar.dart';

class SearchDetailsWidget extends StatelessWidget {
  final String? title;
  final double? rateValue;
  final String? releaseDate;
  final String searchQuery;

  const SearchDetailsWidget({
    super.key,
    required this.title,
    required this.rateValue,
    required this.releaseDate,
    required this.searchQuery,
  });

  @override
  Widget build(BuildContext context) {
    final String year = (releaseDate != null && releaseDate!.length >= 4)
        ? releaseDate!.substring(0, 4)
        : AppStrings.unKnownValue;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Highlighting the searched text
        SearchHighlightText(
          text: title ?? "",
          query: searchQuery,
          textStyle: const TextStyle(
            color: AppColors.textDarkColor,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          highlightStyle: const TextStyle(
            color: AppColors.primaryColor,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.star, color: AppColors.orangeColor, size: 16),
            const SizedBox(width: 4),
            Text(
              rateValue?.toStringAsFixed(1) ?? AppStrings.unKnownValue,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textDarkColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Row(
          children: [
            Icon(
              Icons.local_movies,
              color: AppColors.searchGreyColor,
              size: 16,
            ),
            SizedBox(width: 4),
            Text(
              AppStrings.genere,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.searchGreyColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            const Icon(
              Icons.calendar_today,
              color: AppColors.searchGreyColor,
              size: 16,
            ),
            const SizedBox(width: 4),
            Text(
              year,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.searchGreyColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Row(
          children: [
            Icon(Icons.access_time, color: AppColors.searchGreyColor, size: 16),
            SizedBox(width: 4),
            Text(
              AppStrings.defultMinutes,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.searchGreyColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
