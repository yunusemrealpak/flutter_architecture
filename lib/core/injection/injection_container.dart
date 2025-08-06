import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:network_module/network_module.dart';
import '../constants/app_constants.dart';
import 'injection_container.config.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
  externalPackageModulesBefore: [
    ExternalModule(NetworkModulePackageModule),
  ],
)
Future<void> configureDependencies() async {
  // Initialize all dependencies including external modules
  await getIt.init();
  
  // Configure DioClient after initialization
  final dioClient = getIt<DioClient>();
  dioClient.setBaseOptions(
    baseUrl: AppConstants.baseUrl,
    connectTimeout: AppConstants.connectTimeout,
    receiveTimeout: AppConstants.receiveTimeout,
    sendTimeout: AppConstants.sendTimeout,
  );
}

@module
abstract class RegisterModule {
  // External dependencies that need manual registration
  // Add any third-party dependencies that cannot be registered with @injectable
}