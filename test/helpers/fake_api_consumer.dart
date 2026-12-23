import 'package:vcare/core/api/api_consumer.dart';

/// An [ApiConsumer] that returns canned responses instead of calling the API,
/// so cubits and screens can be tested without the network.
class FakeApiConsumer implements ApiConsumer {
  FakeApiConsumer(this.responses);

  final List<dynamic> responses;
  final List<Map<String, dynamic>> requests = <Map<String, dynamic>>[];
  int _index = 0;

  dynamic _record(
    String method,
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) {
    requests.add(<String, dynamic>{
      'method': method,
      'path': path,
      'data': data,
      'query': queryParameters,
      'headers': headers,
    });
    if (_index >= responses.length) {
      return <String, dynamic>{'status': false, 'message': 'no fake response left'};
    }
    return responses[_index++];
  }

  @override
  Future<dynamic> get(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async =>
      _record('GET', path, data: data, queryParameters: queryParameters, headers: headers);

  @override
  Future<dynamic> post(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async =>
      _record('POST', path, data: data, queryParameters: queryParameters, headers: headers);

  @override
  Future<dynamic> patch(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async =>
      _record('PATCH', path, data: data, queryParameters: queryParameters, headers: headers);

  @override
  Future<dynamic> delete(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async =>
      _record('DELETE', path, data: data, queryParameters: queryParameters, headers: headers);
}
