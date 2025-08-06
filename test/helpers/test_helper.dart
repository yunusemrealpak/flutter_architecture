import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_architecture/core/injection/injection_container.dart';

class MockHttpClient extends Mock {}

class TestHelper {
  static Future<void> setUpTestDependencies() async {
    // Reset GetIt instance before each test
    await getIt.reset();
    
    // Register test dependencies here
    // This is where you would register mocks for your dependencies
  }

  static void tearDownTestDependencies() {
    // Clean up after tests if needed
  }

  static void registerFallbackValues() {
    // Register fallback values for complex types used in mocks
    // Example: registerFallbackValue(const NoParams());
  }
}