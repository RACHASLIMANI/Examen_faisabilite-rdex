import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:visite_pre_rdex/src/core/security/token_store.dart';

/// Answer of a scripted route: status + JSON body.
typedef FakeAnswer = (int, Object?);

/// HTTP adapter answering "METHOD path" routes from a script and recording
/// every request (method, path, query, form fields). No real network.
class RoutedAdapter implements HttpClientAdapter {
  RoutedAdapter(this.routes);

  /// Keys: 'GET visites-preliminaires' (path relative to the base URL, no
  /// query). Values: a fixed answer or a function of the request.
  final Map<String, Object> routes;
  final List<RequestOptions> requests = [];

  List<String> get calls => [
        for (final r in requests) '${r.method} ${_relative(r)}',
      ];

  static String _relative(RequestOptions r) {
    final base = Uri.parse(r.baseUrl).path;
    final path = r.uri.path;
    return Uri.decodeComponent(
      path.startsWith(base) ? path.substring(base.length) : path,
    );
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final key = '${options.method} ${_relative(options)}';
    final route = routes[key];
    if (route == null) {
      return ResponseBody.fromString(
        jsonEncode({'message': 'no fake route for $key'}),
        404,
        headers: _json,
      );
    }
    final (status, body) = route is FakeAnswer
        ? route
        : (route as FakeAnswer Function(RequestOptions))(options);
    return ResponseBody.fromString(jsonEncode(body), status, headers: _json);
  }

  static const _json = {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  };

  @override
  void close({bool force = false}) {}
}

/// Form fields of a multipart request as a map.
Map<String, String> formFields(RequestOptions r) => {
      for (final e in (r.data as FormData).fields) e.key: e.value,
    };

class MemoryTokenStore implements TokenStore {
  String? token;

  @override
  Future<void> clear() async => token = null;

  @override
  Future<String?> readAccessToken() async => token;

  @override
  Future<void> writeAccessToken(String value) async => token = value;
}
