import "dart:async";

import "package:connectivity_plus/connectivity_plus.dart";
import "package:flutter/foundation.dart";
import "package:get/get.dart";

class ConnectivityService extends GetxService {
  static ConnectivityService get find => Get.find<ConnectivityService>();
  final Connectivity _connectivity = Connectivity();

  final RxBool _isConnected = false.obs;
  late final StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;

  bool get isConnected => _isConnected.value;

  Future<ConnectivityService> init() async {
    await _checkInitialConnection();
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
    return this;
  }

  @override
  void onClose() {
    _connectivitySubscription.cancel();
    super.onClose();
  }

  Future<void> _checkInitialConnection() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    _updateConnectionStatus(connectivityResult);
  }

  void _updateConnectionStatus(List<ConnectivityResult> result) {
    if (kDebugMode) {
      print("Connection status changed: $result");
    }
    final hasConnection = result.any((status) => status != ConnectivityResult.none);
    if (_isConnected.value != hasConnection) _isConnected.value = hasConnection;
  }
}
