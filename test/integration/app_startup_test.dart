import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_architecture/core/injection/injection_container.dart';
import 'package:flutter_architecture/features/home/presentation/pages/home_page.dart';
import 'package:flutter_architecture/features/home/presentation/bloc/home_bloc.dart';

void main() {
  group('App Startup Integration Test', () {
    setUp(() async {
      // Clear any existing registrations
      getIt.reset();
      
      // Configure dependencies
      await configureDependencies();
    });

    tearDown(() async {
      await getIt.reset();
    });

    testWidgets('should start app and show HomePage', (WidgetTester tester) async {
      // Test that we can create HomePage widget without errors
      await tester.pumpWidget(
        MaterialApp(
          home: const HomePage(),
        ),
      );

      // Should be able to find the HomePage
      expect(find.byType(HomePage), findsOneWidget);
    });

    test('should resolve HomeBloc from HomePage', () {
      // Test that HomeBloc can be resolved from ServiceLocator
      final homeBloc = getIt<HomeBloc>();
      expect(homeBloc, isA<HomeBloc>());
    });
  });
}