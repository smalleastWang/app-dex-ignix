import '../network_constants.dart';

class DioConfigs {
  final String baseUrl;
  final int receiveTimeout;
  final int connectionTimeout;

  const DioConfigs({
    required this.baseUrl,
    this.receiveTimeout = NetworkConstants.httpReceiveTimeout,
    this.connectionTimeout = NetworkConstants.httpConnectionTimeout,
  });
}
