import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/bloc/base_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_home_items.dart';
import 'home_event.dart';
import 'home_state.dart';

@injectable
class HomeBloc extends BaseBloc<HomeEvent, HomeState> {
  HomeBloc(this._getHomeItems) : super(const HomeInitial()) {
    on<LoadHomeItemsEvent>(_onLoadHomeItems);
    on<RefreshHomeItemsEvent>(_onRefreshHomeItems);
  }

  final GetHomeItems _getHomeItems;

  Future<void> _onLoadHomeItems(
    LoadHomeItemsEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());

    final result = await _getHomeItems(NoParams());

    result.fold(
      (failure) => emit(HomeError(failure)),
      (items) {
        if (items.isEmpty) {
          emit(const HomeEmpty());
        } else {
          emit(HomeLoaded(items));
        }
      },
    );
  }

  Future<void> _onRefreshHomeItems(
    RefreshHomeItemsEvent event,
    Emitter<HomeState> emit,
  ) async {
    final result = await _getHomeItems(NoParams());

    result.fold(
      (failure) => emit(HomeError(failure)),
      (items) {
        if (items.isEmpty) {
          emit(const HomeEmpty());
        } else {
          emit(HomeLoaded(items));
        }
      },
    );
  }
}