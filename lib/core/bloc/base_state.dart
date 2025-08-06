import 'package:equatable/equatable.dart';
import '../error/failures.dart';

abstract class BaseState extends Equatable {
  const BaseState();

  @override
  List<Object?> get props => [];
}

class InitialState extends BaseState {
  const InitialState();
}

class LoadingState extends BaseState {
  const LoadingState();
}

class LoadedState<T> extends BaseState {
  const LoadedState(this.data);

  final T data;

  @override
  List<Object?> get props => [data];
}

class ErrorState extends BaseState {
  const ErrorState(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

class EmptyState extends BaseState {
  const EmptyState();
}

class NoInternetState extends BaseState {
  const NoInternetState();
}