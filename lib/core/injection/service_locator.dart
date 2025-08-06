import 'injection_container.dart';

class ServiceLocator {
  static T get<T extends Object>() {
    return getIt<T>();
  }

  static Future<T> getAsync<T extends Object>() {
    return getIt.getAsync<T>();
  }

  static bool isRegistered<T extends Object>() {
    return getIt.isRegistered<T>();
  }

  static void registerSingleton<T extends Object>(T instance) {
    if (!isRegistered<T>()) {
      getIt.registerSingleton<T>(instance);
    }
  }

  static void registerFactory<T extends Object>(T Function() factory) {
    if (!isRegistered<T>()) {
      getIt.registerFactory<T>(factory);
    }
  }

  static void registerLazySingleton<T extends Object>(T Function() factory) {
    if (!isRegistered<T>()) {
      getIt.registerLazySingleton<T>(factory);
    }
  }

  static Future<void> unregister<T extends Object>() async {
    if (isRegistered<T>()) {
      await getIt.unregister<T>();
    }
  }

  static Future<void> reset() async {
    await getIt.reset();
  }

  static Future<void> resetLazySingleton<T extends Object>() async {
    await getIt.resetLazySingleton<T>();
  }
}