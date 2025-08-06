import '../../../../core/bloc/base_event.dart';

abstract class HomeEvent extends BaseEvent {
  const HomeEvent();
}

class LoadHomeItemsEvent extends HomeEvent {
  const LoadHomeItemsEvent();
}

class RefreshHomeItemsEvent extends HomeEvent {
  const RefreshHomeItemsEvent();
}

class LoadHomeItemEvent extends HomeEvent {
  const LoadHomeItemEvent(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}