import 'package:flutter_bloc/flutter_bloc.dart';
import '../utils/app_logger.dart';

abstract class BaseBloc<Event, State> extends Bloc<Event, State> {
  BaseBloc(super.initialState) {
    _setupLogging();
  }

  void _setupLogging() {
    stream.listen((state) {
      AppLogger.logDebug(
        'State changed: ${state.runtimeType}',
        tag: runtimeType.toString(),
      );
    });
  }

  @override
  void add(Event event) {
    AppLogger.logDebug(
      'Event added: ${event.runtimeType}',
      tag: runtimeType.toString(),
    );
    super.add(event);
  }

  @override
  void addError(Object error, [StackTrace? stackTrace]) {
    AppLogger.logError(
      'Error in bloc: $error',
      tag: runtimeType.toString(),
      error: error,
    );
    super.addError(error, stackTrace);
  }

  @override
  Future<void> close() {
    AppLogger.logDebug(
      'Bloc closed',
      tag: runtimeType.toString(),
    );
    return super.close();
  }
}