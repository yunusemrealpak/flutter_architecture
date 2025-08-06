import 'package:flutter_bloc/flutter_bloc.dart';
import '../utils/app_logger.dart';

class AppBlocObserver extends BlocObserver {
  @override
  void onCreate(BlocBase bloc) {
    super.onCreate(bloc);
    AppLogger.logInfo('Bloc created: ${bloc.runtimeType}', tag: 'BlocObserver');
  }

  @override
  void onEvent(BlocBase bloc, Object? event) {
    if (bloc is Bloc) {
      super.onEvent(bloc, event);
    }
    AppLogger.logDebug(
      'Event: ${event.runtimeType} in ${bloc.runtimeType}',
      tag: 'BlocObserver',
    );
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    AppLogger.logDebug(
      'State changed in ${bloc.runtimeType}: ${change.currentState.runtimeType} -> ${change.nextState.runtimeType}',
      tag: 'BlocObserver',
    );
  }

  @override
  void onTransition(BlocBase bloc, Transition transition) {
    if (bloc is Bloc) {
      super.onTransition(bloc, transition);
    }
    AppLogger.logDebug(
      'Transition in ${bloc.runtimeType}: ${transition.currentState.runtimeType} -> ${transition.nextState.runtimeType}',
      tag: 'BlocObserver',
    );
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    AppLogger.logError(
      'Error in ${bloc.runtimeType}: $error',
      tag: 'BlocObserver',
      error: error,
    );
  }

  @override
  void onClose(BlocBase bloc) {
    super.onClose(bloc);
    AppLogger.logInfo('Bloc closed: ${bloc.runtimeType}', tag: 'BlocObserver');
  }
}