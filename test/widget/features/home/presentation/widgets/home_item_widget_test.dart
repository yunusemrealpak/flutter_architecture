import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_architecture/features/home/domain/entities/home_item.dart';
import 'package:flutter_architecture/features/home/presentation/widgets/home_item_widget.dart';

void main() {
  group('HomeItemWidget', () {
    const tHomeItem = HomeItem(id: 1, title: 'Test Title', description: 'Test Description', imageUrl: 'https://example.com/image.jpg', createdAt: null);

    testWidgets('should display home item information', (WidgetTester tester) async {
      // Arrange
      bool tapped = false;

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: HomeItemWidget(item: tHomeItem, onTap: () => tapped = true))));

      // Assert
      expect(find.text('Test Title'), findsOneWidget);
      expect(find.text('Test Description'), findsOneWidget);
      expect(find.text('ID: 1'), findsOneWidget);

      // Test tap functionality
      await tester.tap(find.byType(InkWell));
      expect(tapped, isTrue);
    });

    testWidgets('should display without image when imageUrl is null', (WidgetTester tester) async {
      // Arrange
      const tHomeItemWithoutImage = HomeItem(id: 2, title: 'Test Title 2', description: 'Test Description 2');

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: HomeItemWidget(item: tHomeItemWithoutImage))));

      // Assert
      expect(find.text('Test Title 2'), findsOneWidget);
      expect(find.text('Test Description 2'), findsOneWidget);
      expect(find.byType(Image), findsNothing);
    });

    testWidgets('should display date when createdAt is provided', (WidgetTester tester) async {
      // Arrange
      final tHomeItemWithDate = HomeItem(id: 3, title: 'Test Title 3', description: 'Test Description 3', createdAt: DateTime(2023, 12, 25));

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: HomeItemWidget(item: tHomeItemWithDate))));

      // Assert
      expect(find.text('Test Title 3'), findsOneWidget);
      expect(find.text('Test Description 3'), findsOneWidget);
      expect(find.text('25/12/2023'), findsOneWidget);
    });
  });
}
