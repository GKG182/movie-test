<<<<<<< HEAD
// lib/widgets/connectivity_wrapper.dart
import 'dart:async';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class ConnectivityWrapper extends StatefulWidget {
  final Widget child;
  final GlobalKey<NavigatorState> navigatorKey;

  const ConnectivityWrapper({
    super.key,
    required this.child,
    required this.navigatorKey,
  });

  @override
  State<ConnectivityWrapper> createState() => _ConnectivityWrapperState();
}

class _ConnectivityWrapperState extends State<ConnectivityWrapper> {
  StreamSubscription<InternetStatus>? _subscription;
  bool _dialogShowing = false;
  bool _checkingRetry = false;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      _subscription = InternetConnection().onStatusChange.listen(_handleStatus);
    }
  }

  void _handleStatus(InternetStatus status) {
    final isConnected = status == InternetStatus.connected;
    if (!isConnected) {
      _showNoInternetDialog();
    } else {
      _dismissDialog();
    }
  }

  void _showNoInternetDialog() {
    if (_dialogShowing) return;

    final ctx = widget.navigatorKey.currentContext;
    if (ctx == null) return;

    _dialogShowing = true;

    showDialog(
      context: ctx,
      barrierDismissible: false,
      builder: (dialogContext) {
        return PopScope(
          canPop: false, // block the back button from dismissing it
          child: StatefulBuilder(
            builder: (context, setDialogState) {
              return AlertDialog(
                icon: const Icon(Icons.wifi_off_rounded, size: 40),
                title: const Text("No Internet Connection"),
                content: const Text(
                  "Please check your internet connection and try again.",
                ),
                actions: [
                  FilledButton(
                    onPressed: _checkingRetry
                        ? null
                        : () async {
                            setDialogState(() => _checkingRetry = true);
                            final hasInternet =
                                await InternetConnection().hasInternetAccess;
                            setDialogState(() => _checkingRetry = false);

                            if (hasInternet) {
                              _dismissDialog();
                            }
                          },
                    child: _checkingRetry
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text("Retry"),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  void _dismissDialog() {
    if (!_dialogShowing) return;
    _dialogShowing = false;
    if (widget.navigatorKey.currentState?.canPop() ?? false) {
      widget.navigatorKey.currentState?.pop();
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
=======
// lib/widgets/connectivity_wrapper.dart
import 'dart:async';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class ConnectivityWrapper extends StatefulWidget {
  final Widget child;
  final GlobalKey<NavigatorState> navigatorKey;

  const ConnectivityWrapper({
    super.key,
    required this.child,
    required this.navigatorKey,
  });

  @override
  State<ConnectivityWrapper> createState() => _ConnectivityWrapperState();
}

class _ConnectivityWrapperState extends State<ConnectivityWrapper> {
  StreamSubscription<InternetStatus>? _subscription;
  bool _dialogShowing = false;
  bool _checkingRetry = false;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      _subscription = InternetConnection().onStatusChange.listen(_handleStatus);
    }
  }

  void _handleStatus(InternetStatus status) {
    final isConnected = status == InternetStatus.connected;
    if (!isConnected) {
      _showNoInternetDialog();
    } else {
      _dismissDialog();
    }
  }

  void _showNoInternetDialog() {
    if (_dialogShowing) return;

    final ctx = widget.navigatorKey.currentContext;
    if (ctx == null) return;

    _dialogShowing = true;

    showDialog(
      context: ctx,
      barrierDismissible: false,
      builder: (dialogContext) {
        return PopScope(
          canPop: false, // block the back button from dismissing it
          child: StatefulBuilder(
            builder: (context, setDialogState) {
              return AlertDialog(
                icon: const Icon(Icons.wifi_off_rounded, size: 40),
                title: const Text("No Internet Connection"),
                content: const Text(
                  "Please check your internet connection and try again.",
                ),
                actions: [
                  FilledButton(
                    onPressed: _checkingRetry
                        ? null
                        : () async {
                            setDialogState(() => _checkingRetry = true);
                            final hasInternet =
                                await InternetConnection().hasInternetAccess;
                            setDialogState(() => _checkingRetry = false);

                            if (hasInternet) {
                              _dismissDialog();
                            }
                          },
                    child: _checkingRetry
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text("Retry"),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  void _dismissDialog() {
    if (!_dialogShowing) return;
    _dialogShowing = false;
    if (widget.navigatorKey.currentState?.canPop() ?? false) {
      widget.navigatorKey.currentState?.pop();
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
>>>>>>> origin/main
