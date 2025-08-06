import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'network_injection.module.dart';
import '../client/dio_client.dart';
import '../config/network_config.dart';

@InjectableInit.microPackage()
Future<void> configureNetworkDependencies(GetIt getIt, {NetworkConfig? config}) async {
  final module = NetworkModulePackageModule();
  await module.init(GetItHelper(getIt));
  
  // Configure DioClient with config if provided
  if (config != null) {
    final dioClient = getIt<DioClient>();
    dioClient.setBaseOptions(
      baseUrl: config.baseUrl,
      connectTimeout: config.connectTimeout,
      receiveTimeout: config.receiveTimeout,
      sendTimeout: config.sendTimeout,
    );
  }
}