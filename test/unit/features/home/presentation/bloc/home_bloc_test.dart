import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_architecture/core/error/failures.dart';
import 'package:flutter_architecture/core/usecases/usecase.dart';
import 'package:flutter_architecture/features/home/domain/entities/home_item.dart';
import 'package:flutter_architecture/features/home/domain/usecases/get_home_items.dart';
import 'package:flutter_architecture/features/home/presentation/bloc/home_bloc.dart';
import 'package:flutter_architecture/features/home/presentation/bloc/home_event.dart';
import 'package:flutter_architecture/features/home/presentation/bloc/home_state.dart';

class MockGetHomeItems extends Mock implements GetHomeItems {}

void main() {
  late HomeBloc homeBloc;
  late MockGetHomeItems mockGetHomeItems;

  setUp(() {
    mockGetHomeItems = MockGetHomeItems();
    homeBloc = HomeBloc(mockGetHomeItems);
  });

  tearDown(() {
    homeBloc.close();
  });

  const tHomeItems = [HomeItem(id: 1, title: 'Test Title 1', description: 'Test Description 1'), HomeItem(id: 2, title: 'Test Title 2', description: 'Test Description 2')];

  setUpAll(() {
    registerFallbackValue(NoParams());
  });

  group('HomeBloc', () {
    test('initial state should be HomeInitial', () {
      expect(homeBloc.state, equals(const HomeInitial()));
    });

    group('LoadHomeItemsEvent', () {
      blocTest<HomeBloc, HomeState>(
        'should emit [HomeLoading, HomeLoaded] when data is gotten successfully',
        build: () {
          when(() => mockGetHomeItems(any())).thenAnswer((_) async => const Right(tHomeItems));
          return homeBloc;
        },
        act: (bloc) => bloc.add(const LoadHomeItemsEvent()),
        expect: () => [const HomeLoading(), const HomeLoaded(tHomeItems)],
        verify: (_) {
          verify(() => mockGetHomeItems(NoParams())).called(1);
        },
      );

      blocTest<HomeBloc, HomeState>(
        'should emit [HomeLoading, HomeEmpty] when data is empty',
        build: () {
          when(() => mockGetHomeItems(any())).thenAnswer((_) async => const Right([]));
          return homeBloc;
        },
        act: (bloc) => bloc.add(const LoadHomeItemsEvent()),
        expect: () => [const HomeLoading(), const HomeEmpty()],
        verify: (_) {
          verify(() => mockGetHomeItems(NoParams())).called(1);
        },
      );

      blocTest<HomeBloc, HomeState>(
        'should emit [HomeLoading, HomeError] when getting data fails',
        build: () {
          const tFailure = ServerFailure(message: 'Server Error');
          when(() => mockGetHomeItems(any())).thenAnswer((_) async => const Left(tFailure));
          return homeBloc;
        },
        act: (bloc) => bloc.add(const LoadHomeItemsEvent()),
        expect: () => [const HomeLoading(), const HomeError(ServerFailure(message: 'Server Error'))],
        verify: (_) {
          verify(() => mockGetHomeItems(NoParams())).called(1);
        },
      );
    });

    group('RefreshHomeItemsEvent', () {
      blocTest<HomeBloc, HomeState>(
        'should emit [HomeLoaded] when refresh is successful',
        build: () {
          when(() => mockGetHomeItems(any())).thenAnswer((_) async => const Right(tHomeItems));
          return homeBloc;
        },
        act: (bloc) => bloc.add(const RefreshHomeItemsEvent()),
        expect: () => [const HomeLoaded(tHomeItems)],
        verify: (_) {
          verify(() => mockGetHomeItems(NoParams())).called(1);
        },
      );

      blocTest<HomeBloc, HomeState>(
        'should emit [HomeError] when refresh fails',
        build: () {
          const tFailure = NetworkFailure(message: 'Network Error');
          when(() => mockGetHomeItems(any())).thenAnswer((_) async => const Left(tFailure));
          return homeBloc;
        },
        act: (bloc) => bloc.add(const RefreshHomeItemsEvent()),
        expect: () => [const HomeError(NetworkFailure(message: 'Network Error'))],
        verify: (_) {
          verify(() => mockGetHomeItems(NoParams())).called(1);
        },
      );
    });
  });
}
