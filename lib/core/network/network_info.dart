import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

abstract class NetworkInfo {
  Future<bool> get isConnected;
  Stream<bool> get onConnectivityChanged;
}

class NetworkInfoImpl implements NetworkInfo {
  final Connectivity connectivity;
  final StreamController<bool> _connectivityStreamController =
      StreamController<bool>.broadcast();

  NetworkInfoImpl(this.connectivity) {
    connectivity.onConnectivityChanged.listen((results) {
      _connectivityStreamController.add(_isConnected(results));
    });
  }

  bool _isConnected(List<ConnectivityResult> results) {
    return results.any(
      (result) =>
          result == ConnectivityResult.wifi ||
          result == ConnectivityResult.mobile ||
          result == ConnectivityResult.ethernet,
    );
  }

  @override
  Future<bool> get isConnected async {
    final results = await connectivity.checkConnectivity();
    return _isConnected(results);
  }

  @override
  Stream<bool> get onConnectivityChanged =>
      _connectivityStreamController.stream;

  void dispose() {
    _connectivityStreamController.close();
  }
}
