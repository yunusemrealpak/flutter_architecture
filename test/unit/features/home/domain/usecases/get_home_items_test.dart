import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_architecture/core/error/failures.dart';
import 'package:flutter_architecture/core/usecases/usecase.dart';
import 'package:flutter_architecture/features/home/domain/entities/home_item.dart';
import 'package:flutter_architecture/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_architecture/features/home/domain/usecases/get_home_items.dart';

class MockHomeRepository extends Mock implements HomeRepository {}

void main() {
  late GetHomeItems useCase;
  late MockHomeRepository mockRepository;

  setUp(() {
    mockRepository = MockHomeRepository();
    useCase = GetHomeItems(mockRepository);
  });

  const tHomeItems = [HomeItem(id: 1, title: 'Test Title 1', description: 'Test Description 1'), HomeItem(id: 2, title: 'Test Title 2', description: 'Test Description 2')];

  group('GetHomeItems', () {
    test('should get home items from the repository', () async {
      // Arrange
      when(() => mockRepository.getHomeItems()).thenAnswer((_) async => const Right(tHomeItems));

      // Act
      final result = await useCase(NoParams());

      // Assert
      expect(result, const Right(tHomeItems));
      verify(() => mockRepository.getHomeItems()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return failure when repository returns failure', () async {
      // Arrange
      const tFailure = ServerFailure(message: 'Server Error');
      when(() => mockRepository.getHomeItems()).thenAnswer((_) async => const Left(tFailure));

      // Act
      final result = await useCase(NoParams());

      // Assert
      expect(result, const Left(tFailure));
      verify(() => mockRepository.getHomeItems()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });
  });
}
