<<<<<<< HEAD
// lib/model/api_exception.dart
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

/// Broad category of failure — useful if you ever want to branch
/// on error type (e.g. show a "Log in again" button only for [unauthorized]).
enum ApiExceptionType {
  noInternet,
  timeout,
  badRequest,
  unauthorized,
  forbidden,
  notFound,
  conflict,
  tooManyRequests,
  server,
  parsing,
  unknown,
}

/// A normalized, user-friendly exception for API/network failures.
///
/// Create one from an HTTP status code with [ApiException.fromStatusCode],
/// or from a caught error/exception with [ApiException.fromException].
class ApiException implements Exception {
  final String message;
  final IconData icon;
  final ApiExceptionType type;
  final int? statusCode;

  const ApiException({
    required this.message,
    required this.icon,
    required this.type,
    this.statusCode,
  });

  /// Maps an HTTP response status code to a friendly [ApiException].
  factory ApiException.fromStatusCode(int statusCode) {
    switch (statusCode) {
      case 400:
        return const ApiException(
          message: "That request didn't look right. Please try again.",
          icon: Icons.error_outline_rounded,
          type: ApiExceptionType.badRequest,
          statusCode: 400,
        );
      case 401:
        return const ApiException(
          message: "You're not authorized. Please log in again.",
          icon: Icons.lock_outline_rounded,
          type: ApiExceptionType.unauthorized,
          statusCode: 401,
        );
      case 403:
        return const ApiException(
          message: "You don't have permission to view this.",
          icon: Icons.block_rounded,
          type: ApiExceptionType.forbidden,
          statusCode: 403,
        );
      case 404:
        return const ApiException(
          message: "We couldn't find what you're looking for.",
          icon: Icons.search_off_rounded,
          type: ApiExceptionType.notFound,
          statusCode: 404,
        );
      case 409:
        return const ApiException(
          message: "There was a conflict processing your request.",
          icon: Icons.sync_problem_rounded,
          type: ApiExceptionType.conflict,
          statusCode: 409,
        );
      case 429:
        return const ApiException(
          message: "Too many requests. Please slow down and try again shortly.",
          icon: Icons.hourglass_bottom_rounded,
          type: ApiExceptionType.tooManyRequests,
          statusCode: 429,
        );
      case 500:
      case 502:
      case 503:
      case 504:
        return ApiException(
          message: "Something went wrong on our end. Please try again later.",
          icon: Icons.dns_rounded,
          type: ApiExceptionType.server,
          statusCode: statusCode,
        );
      default:
        return ApiException(
          message: "Something unexpected happened (code $statusCode).",
          icon: Icons.help_outline_rounded,
          type: ApiExceptionType.unknown,
          statusCode: statusCode,
        );
    }
  }

  /// Maps a caught error (from a try/catch around an http call) to a
  /// friendly [ApiException] — covers no-internet, timeouts, and bad
  /// responses that couldn't be parsed as JSON.
  factory ApiException.fromException(Object error) {
    // Already normalized — pass it through untouched.
    if (error is ApiException) return error;

    if (error is SocketException) {
      return const ApiException(
        message: "No internet connection. Please check your network.",
        icon: Icons.wifi_off_rounded,
        type: ApiExceptionType.noInternet,
      );
    }

    if (error is TimeoutException) {
      return const ApiException(
        message: "The request took too long. Please try again.",
        icon: Icons.timer_off_rounded,
        type: ApiExceptionType.timeout,
      );
    }

    if (error is http.ClientException) {
      return const ApiException(
        message: "Couldn't reach the server. Please check your connection.",
        icon: Icons.wifi_off_rounded,
        type: ApiExceptionType.noInternet,
      );
    }

    if (error is FormatException) {
      return const ApiException(
        message: "We received an unexpected response. Please try again.",
        icon: Icons.data_object_rounded,
        type: ApiExceptionType.parsing,
      );
    }

    return ApiException(
      message: "Something went wrong. Please try again.",
      icon: Icons.error_outline_rounded,
      type: ApiExceptionType.unknown,
    );
  }

  @override
  String toString() => message;
}

/// Drop-in widget for a FutureProvider's `.when(error: ...)` builder.
/// Normalizes whatever error object comes through and shows an
/// emoji + message + optional retry button.
class ApiErrorView extends StatelessWidget {
  final Object error;
  final VoidCallback? onRetry;

  const ApiErrorView({super.key, required this.error, this.onRetry});

  @override
  Widget build(BuildContext context) {
    final apiException = ApiException.fromException(error);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              apiException.icon,
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 12),
            Text(
              apiException.message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text("Retry"),
              ),
            ],
          ],
        ),
      ),
    );
  }
=======
// lib/model/api_exception.dart
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

/// Broad category of failure — useful if you ever want to branch
/// on error type (e.g. show a "Log in again" button only for [unauthorized]).
enum ApiExceptionType {
  noInternet,
  timeout,
  badRequest,
  unauthorized,
  forbidden,
  notFound,
  conflict,
  tooManyRequests,
  server,
  parsing,
  unknown,
}

/// A normalized, user-friendly exception for API/network failures.
///
/// Create one from an HTTP status code with [ApiException.fromStatusCode],
/// or from a caught error/exception with [ApiException.fromException].
class ApiException implements Exception {
  final String message;
  final IconData icon;
  final ApiExceptionType type;
  final int? statusCode;

  const ApiException({
    required this.message,
    required this.icon,
    required this.type,
    this.statusCode,
  });

  /// Maps an HTTP response status code to a friendly [ApiException].
  factory ApiException.fromStatusCode(int statusCode) {
    switch (statusCode) {
      case 400:
        return const ApiException(
          message: "That request didn't look right. Please try again.",
          icon: Icons.error_outline_rounded,
          type: ApiExceptionType.badRequest,
          statusCode: 400,
        );
      case 401:
        return const ApiException(
          message: "You're not authorized. Please log in again.",
          icon: Icons.lock_outline_rounded,
          type: ApiExceptionType.unauthorized,
          statusCode: 401,
        );
      case 403:
        return const ApiException(
          message: "You don't have permission to view this.",
          icon: Icons.block_rounded,
          type: ApiExceptionType.forbidden,
          statusCode: 403,
        );
      case 404:
        return const ApiException(
          message: "We couldn't find what you're looking for.",
          icon: Icons.search_off_rounded,
          type: ApiExceptionType.notFound,
          statusCode: 404,
        );
      case 409:
        return const ApiException(
          message: "There was a conflict processing your request.",
          icon: Icons.sync_problem_rounded,
          type: ApiExceptionType.conflict,
          statusCode: 409,
        );
      case 429:
        return const ApiException(
          message: "Too many requests. Please slow down and try again shortly.",
          icon: Icons.hourglass_bottom_rounded,
          type: ApiExceptionType.tooManyRequests,
          statusCode: 429,
        );
      case 500:
      case 502:
      case 503:
      case 504:
        return ApiException(
          message: "Something went wrong on our end. Please try again later.",
          icon: Icons.dns_rounded,
          type: ApiExceptionType.server,
          statusCode: statusCode,
        );
      default:
        return ApiException(
          message: "Something unexpected happened (code $statusCode).",
          icon: Icons.help_outline_rounded,
          type: ApiExceptionType.unknown,
          statusCode: statusCode,
        );
    }
  }

  /// Maps a caught error (from a try/catch around an http call) to a
  /// friendly [ApiException] — covers no-internet, timeouts, and bad
  /// responses that couldn't be parsed as JSON.
  factory ApiException.fromException(Object error) {
    // Already normalized — pass it through untouched.
    if (error is ApiException) return error;

    if (error is SocketException) {
      return const ApiException(
        message: "No internet connection. Please check your network.",
        icon: Icons.wifi_off_rounded,
        type: ApiExceptionType.noInternet,
      );
    }

    if (error is TimeoutException) {
      return const ApiException(
        message: "The request took too long. Please try again.",
        icon: Icons.timer_off_rounded,
        type: ApiExceptionType.timeout,
      );
    }

    if (error is http.ClientException) {
      return const ApiException(
        message: "Couldn't reach the server. Please check your connection.",
        icon: Icons.wifi_off_rounded,
        type: ApiExceptionType.noInternet,
      );
    }

    if (error is FormatException) {
      return const ApiException(
        message: "We received an unexpected response. Please try again.",
        icon: Icons.data_object_rounded,
        type: ApiExceptionType.parsing,
      );
    }

    return ApiException(
      message: "Something went wrong. Please try again.",
      icon: Icons.error_outline_rounded,
      type: ApiExceptionType.unknown,
    );
  }

  @override
  String toString() => message;
}

/// Drop-in widget for a FutureProvider's `.when(error: ...)` builder.
/// Normalizes whatever error object comes through and shows an
/// emoji + message + optional retry button.
class ApiErrorView extends StatelessWidget {
  final Object error;
  final VoidCallback? onRetry;

  const ApiErrorView({super.key, required this.error, this.onRetry});

  @override
  Widget build(BuildContext context) {
    final apiException = ApiException.fromException(error);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              apiException.icon,
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 12),
            Text(
              apiException.message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text("Retry"),
              ),
            ],
          ],
        ),
      ),
    );
  }
>>>>>>> origin/main
}