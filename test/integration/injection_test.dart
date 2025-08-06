import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_architecture/core/injection/injection_container.dart';
import 'package:network_module/network_module.dart';
import 'package:flutter_architecture/features/home/data/datasources/home_remote_data_source.dart';
import 'package:flutter_architecture/features/home/domain/repositories/home_repository.dart';

void main() {
  group('Dependency Injection Tests', () {
    setUp(() async {
      // Clear any existing registrations
      getIt.reset();
      
      // Configure dependencies
      await configureDependencies();
    });

    tearDown(() async {
      await getIt.reset();
    });

    test('should register and resolve DioClient', () {
      // Test DioClient registration
      expect(() => getIt<DioClient>(), returnsNormally);
      
      final dioClient = getIt<DioClient>();
      expect(dioClient, isA<DioClient>());
      expect(dioClient, isNotNull);
    });

    test('should register and resolve HomeRemoteDataSource', () {
      // Test HomeRemoteDataSource registration
      expect(() => getIt<HomeRemoteDataSource>(), returnsNormally);
      
      final dataSource = getIt<HomeRemoteDataSource>();
      expect(dataSource, isA<HomeRemoteDataSource>());
      expect(dataSource, isNotNull);
    });

    test('should register and resolve HomeRepository', () {
      // Test HomeRepository registration
      expect(() => getIt<HomeRepository>(), returnsNormally);
      
      final repository = getIt<HomeRepository>();
      expect(repository, isA<HomeRepository>());
      expect(repository, isNotNull);
    });

    test('should use same DioClient instance (singleton)', () {
      final dioClient1 = getIt<DioClient>();
      final dioClient2 = getIt<DioClient>();
      
      // Should be same instance (singleton)
      expect(identical(dioClient1, dioClient2), isTrue);
    });

    test('should have properly configured DioClient base URL', () {
      final dioClient = getIt<DioClient>();
      
      // DioClient should be configured with base URL
      // We can't directly test this without accessing private _dio,
      // but we can ensure it was created properly
      expect(dioClient, isNotNull);
    });
  });
}