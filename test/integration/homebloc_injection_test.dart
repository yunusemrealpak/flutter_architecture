import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_architecture/core/injection/injection_container.dart';
import 'package:flutter_architecture/features/home/presentation/bloc/home_bloc.dart';

void main() {
  group('HomeBloc Injection Test', () {
    setUp(() async {
      // Clear any existing registrations
      getIt.reset();
      
      // Configure dependencies
      await configureDependencies();
    });

    tearDown(() async {
      await getIt.reset();
    });

    test('should register and resolve HomeBloc', () {
      // Test HomeBloc registration
      expect(() => getIt<HomeBloc>(), returnsNormally);
      
      final homeBloc = getIt<HomeBloc>();
      expect(homeBloc, isA<HomeBloc>());
      expect(homeBloc, isNotNull);
    });

    test('should create multiple HomeBloc instances (factory)', () {
      final homeBloc1 = getIt<HomeBloc>();
      final homeBloc2 = getIt<HomeBloc>();
      
      // Should be different instances (factory)
      expect(identical(homeBloc1, homeBloc2), isFalse);
      expect(homeBloc1, isA<HomeBloc>());
      expect(homeBloc2, isA<HomeBloc>());
    });
  });
}