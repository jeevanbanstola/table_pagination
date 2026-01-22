import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:table_pagination/table_pagination.dart';

void main() {
  testWidgets('TablePagination renders correctly', (WidgetTester tester) async {
    int? changedIndex;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TablePagination(
            handleIndexChange: (index) {
              changedIndex = index;
            },
            pageIndex: 1,
            totalRows: 100,
            limit: 10,
          ),
        ),
      ),
    );

    expect(find.text('Page 1 of 10'), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);

    await tester.tap(find.byIcon(Icons.chevron_right));
    expect(changedIndex, 2);
  });
}
