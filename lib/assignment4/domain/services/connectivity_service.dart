import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  static final ConnectivityService instance = ConnectivityService._init();
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _subscription;
  bool _isOnline = true;

  // Callback for connectivity changes
  Function(bool isOnline)? onConnectivityChanged;

  ConnectivityService._init() {
    _subscription = _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  bool get isOnline => _isOnline;

  Future<void> _updateConnectionStatus(List<ConnectivityResult> results) async {
    final wasOnline = _isOnline;
    _isOnline = results.any((result) => result != ConnectivityResult.none);

    // Notify if connectivity changed
    if (wasOnline != _isOnline && onConnectivityChanged != null) {
      onConnectivityChanged!(_isOnline);
    }
  }

  // Check current connectivity
  Future<bool> checkConnectivity() async {
    final results = await _connectivity.checkConnectivity();
    _isOnline = results.any((result) => result != ConnectivityResult.none);
    return _isOnline;
  }

  // Initialize - check initial state
  Future<void> initialize() async {
    await checkConnectivity();
  }

  void dispose() {
    _subscription.cancel();
  }
}