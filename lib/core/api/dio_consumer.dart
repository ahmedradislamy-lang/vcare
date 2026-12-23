import 'package:dio/dio.dart';
import 'package:vcare/core/api/api_consumer.dart';
import 'package:vcare/core/api/end_points.dart';
import 'package:vcare/core/errors/error_model.dart';

class DioConsumer implements ApiConsumer {
  final Dio dio;

  DioConsumer(this.dio) {
    dio.options
      ..baseUrl = EndPoints.baseUrl
      ..connectTimeout = const Duration(seconds: 20)
      ..receiveTimeout = const Duration(seconds: 20)
      ..headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };
  }

  /// Runs a request and turns a network failure into the error map the cubits
  /// already understand, so no raw `DioException` text reaches the UI.
  Future<dynamic> _send(Future<Response<dynamic>> Function() request) async {
    try {
      final response = await request();
      final data = response.data;
      if (data is Map) {
        return data;
      }
      // Anything that is not the API's JSON object (an HTML error page, a
      // proxy notice, an empty body) is reported as an error instead of
      // letting a type error surface in the cubits.
      return const ErrorModel(message: 'رد غير متوقع من السيرفر، حاول مرة أخرى').toJson();
    } on DioException catch (exception) {
      return ErrorModel.fromDioException(exception).toJson();
    }
  }

  @override
  Future<dynamic> get(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) {
    return _send(() => dio.get(
          path,
          data: data,
          queryParameters: queryParameters,
          options: Options(headers: headers),
        ));
  }

  @override
  Future<dynamic> post(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) {
    return _send(() => dio.post(
          path,
          data: data,
          queryParameters: queryParameters,
          options: Options(headers: headers),
        ));
  }

  @override
  Future<dynamic> patch(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) {
    return _send(() => dio.patch(
          path,
          data: data,
          queryParameters: queryParameters,
          options: Options(headers: headers),
        ));
  }

  @override
  Future<dynamic> delete(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) {
    return _send(() => dio.delete(
          path,
          data: data,
          queryParameters: queryParameters,
          options: Options(headers: headers),
        ));
  }
}
