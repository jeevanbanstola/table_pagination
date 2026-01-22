library table_pagination;

import 'package:flutter/material.dart';

/// A table pagination widget that provides navigation between pages.
class TablePagination extends StatelessWidget {
  /// Callback function when the page index changes.
  final Function(int) handleIndexChange;

  /// The current page index (1-based).
  final int pageIndex;

  /// Total number of rows across all pages.
  final int totalRows;

  /// Number of rows per page.
  final int limit;

  /// The primary color for the pagination widgets.
  final Color kcPrimaryColor;

  const TablePagination({
    super.key,
    required this.handleIndexChange,
    required this.pageIndex,
    required this.totalRows,
    required this.limit,
    this.kcPrimaryColor = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    final int totalPages = (totalRows / limit).ceil().clamp(1, double.infinity).toInt();

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: Icon(Icons.first_page, color: kcPrimaryColor),
          onPressed: pageIndex > 1 ? () => handleIndexChange(1) : null,
        ),
        IconButton(
          icon: Icon(Icons.chevron_left, color: kcPrimaryColor),
          onPressed: pageIndex > 1 ? () => handleIndexChange(pageIndex - 1) : null,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            'Page $pageIndex of $totalPages',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        IconButton(
          icon: Icon(Icons.chevron_right, color: kcPrimaryColor),
          onPressed: pageIndex < totalPages ? () => handleIndexChange(pageIndex + 1) : null,
        ),
        IconButton(
          icon: Icon(Icons.last_page, color: kcPrimaryColor),
          onPressed: pageIndex < totalPages ? () => handleIndexChange(totalPages) : null,
        ),
      ],
    );
  }
}
