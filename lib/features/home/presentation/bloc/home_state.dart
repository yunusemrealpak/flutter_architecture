import '../../../../core/bloc/base_state.dart';
import '../../domain/entities/home_item.dart';

abstract class HomeState extends BaseState {
  const HomeState();
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  const HomeLoaded(this.items);

  final List<HomeItem> items;

  @override
  List<Object?> get props => [items];
}

class HomeError extends HomeState {
  const HomeError(this.failure);

  final dynamic failure;

  @override
  List<Object?> get props => [failure];
}

class HomeEmpty extends HomeState {
  const HomeEmpty();
}