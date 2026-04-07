import 'package:http/http.dart' as http;

abstract class NetworkInfo {
  Future<bool> get isConnected;

  http.Client get client;
}

class NetworkInfoImpl implements NetworkInfo {
  final http.Client _client;

  NetworkInfoImpl(this._client);

  @override
  Future<bool> get isConnected async => true;

  @override
  http.Client get client => _client;
}
