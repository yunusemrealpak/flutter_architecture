import 'package:equatable/equatable.dart';

abstract class BaseEvent extends Equatable {
  const BaseEvent();

  @override
  List<Object?> get props => [];
}

class LoadDataEvent extends BaseEvent {
  const LoadDataEvent();
}

class RefreshDataEvent extends BaseEvent {
  const RefreshDataEvent();
}

class RetryEvent extends BaseEvent {
  const RetryEvent();
}

class ResetEvent extends BaseEvent {
  const ResetEvent();
}