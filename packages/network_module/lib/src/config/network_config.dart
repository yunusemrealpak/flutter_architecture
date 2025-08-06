class NetworkConfig {
  const NetworkConfig({
    required this.baseUrl,
    this.connectTimeout = 30000,
    this.receiveTimeout = 30000,
    this.sendTimeout = 30000,
  });

  final String baseUrl;
  final int connectTimeout;
  final int receiveTimeout;
  final int sendTimeout;
}