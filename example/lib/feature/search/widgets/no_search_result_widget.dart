import 'package:example/core/helpers.dart';
import 'package:flutter/material.dart';

class NoSearchResultsWidget extends StatelessWidget {
  const NoSearchResultsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.search_off, size: 76, color: AppColors.primaryColor),
        SizedBox(height: 16),
        Text(
          AppStrings.noSearchResultFound,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textDarkColor,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8),
        Text(
          AppStrings.watchListEmptySubtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.searchGreyColor,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
