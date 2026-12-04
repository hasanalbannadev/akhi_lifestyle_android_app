import 'package:dio/dio.dart';

class ApiException implements Exception {
  const ApiException(this.message, [this.status = 0]);

  final String message;
  final int status;

  factory ApiException.fromDio(DioException e) {
    final res = e.response;
    if (res == null) {
      return const ApiException(
        'Cannot reach the server. Check your internet and try again.',
      );
    }
    var msg = 'Error ${res.statusCode}';
    final data = res.data;
    if (data is Map && data['detail'] != null) {
      final d = data['detail'];
      if (d is String) {
        msg = d;
      } else if (d is List && d.isNotEmpty && d.first is Map) {
        msg = (d.first as Map)['msg']?.toString() ?? msg;
      }
    }
    return ApiException(msg, res.statusCode ?? 0);
  }

  @override
  String toString() => message;
}

/// Human readable text for any error.
String errorText(Object e) =>
    e is ApiException ? e.message : 'Something went wrong. Please try again.';
