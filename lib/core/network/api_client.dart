import 'dart:async';
import 'package:dio/dio.dart';
import 'package:akhi_lifestyle/core/config/app_config.dart';
import 'package:akhi_lifestyle/core/network/api_exception.dart';
import 'package:akhi_lifestyle/core/storage/cart_token_storage.dart';
import 'package:akhi_lifestyle/core/storage/token_storage.dart';

/// Single door for every API call. Adds the Bearer token (auth: true) and the
/// guest cart token (cart: true), and converts errors to [ApiException].
class ApiClient {
  ApiClient({required this.tokens, this.cartTokens, Dio? dio})
      : _dio = dio ??
            Dio(BaseOptions(
              baseUrl: AppConfig.apiBase,
              connectTimeout: const Duration(seconds: 20),
              receiveTimeout: const Duration(seconds: 30),
              headers: {'Accept': 'application/json'},
            )) {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: _onRequest,
      onError: _onError,
    ));
  }

  final Dio _dio;
  final TokenStorage tokens;
  final CartTokenStorage? cartTokens;
  final _unauthorized = StreamController<void>.broadcast();

  /// Fires when an authenticated call returned 401 (token already cleared).
  Stream<void> get onUnauthorized => _unauthorized.stream;

  Future<void> _onRequest(
      RequestOptions o, RequestInterceptorHandler handler) async {
    if (o.extra['auth'] == true) {
      final t = await tokens.read();
      if (t != null && t.isNotEmpty) o.headers['Authorization'] = 'Bearer $t';
    }
    if (o.extra['cart'] == true && cartTokens != null) {
      o.headers['X-Cart-Token'] = await cartTokens!.get();
    }
    handler.next(o);
  }

  Future<void> _onError(
      DioException e, ErrorInterceptorHandler handler) async {
    if (e.response?.statusCode == 401 && e.requestOptions.extra['auth'] == true) {
      await tokens.clear();
      _unauthorized.add(null);
    }
    handler.next(e);
  }

  Future<dynamic> get(String path,
          {Map<String, dynamic>? query, bool auth = false, bool cart = false}) =>
      _send('GET', path, query: query, auth: auth, cart: cart);

  Future<dynamic> post(String path,
          {Object? body,
          Map<String, dynamic>? query,
          bool auth = false,
          bool cart = false}) =>
      _send('POST', path, body: body, query: query, auth: auth, cart: cart);

  Future<dynamic> put(String path,
          {Object? body,
          Map<String, dynamic>? query,
          bool auth = false,
          bool cart = false}) =>
      _send('PUT', path, body: body, query: query, auth: auth, cart: cart);

  Future<dynamic> patch(String path,
          {Object? body, bool auth = false, bool cart = false}) =>
      _send('PATCH', path, body: body, auth: auth, cart: cart);

  Future<dynamic> delete(String path,
          {Map<String, dynamic>? query, bool auth = false, bool cart = false}) =>
      _send('DELETE', path, query: query, auth: auth, cart: cart);

  /// Multipart upload of one file (field name "file").
  Future<dynamic> upload(String path, String filePath, {bool auth = true}) async {
    final form = FormData.fromMap({'file': await MultipartFile.fromFile(filePath)});
    return _send('POST', path, body: form, auth: auth);
  }

  Future<dynamic> _send(
    String method,
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    bool auth = false,
    bool cart = false,
  }) async {
    try {
      final r = await _dio.request<dynamic>(
        path,
        data: body,
        queryParameters: _clean(query),
        options: Options(method: method, extra: {'auth': auth, 'cart': cart}),
      );
      return r.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Map<String, dynamic>? _clean(Map<String, dynamic>? q) {
    if (q == null) return null;
    final m = Map<String, dynamic>.from(q)
      ..removeWhere((k, v) => v == null || v == '');
    return m.isEmpty ? null : m;
  }

  void dispose() => _unauthorized.close();
}
