import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vcare/core/errors/error_model.dart';

void main() {
  test('fromJson reads the API error shape', () {
    final model = ErrorModel.fromJson(<String, dynamic>{'status': false, 'message': 'not found'});

    expect(model.message, 'not found');
    expect(model.status, isFalse);
  });

  test('fromJson falls back when the message is missing', () {
    final model = ErrorModel.fromJson(<String, dynamic>{});

    expect(model.message, isNotEmpty);
    expect(model.status, isFalse);
  });

  test('fromDioException keeps the server message on a bad response', () {
    final options = RequestOptions(path: 'auth/login');
    final exception = DioException(
      requestOptions: options,
      type: DioExceptionType.badResponse,
      response: Response<dynamic>(
        requestOptions: options,
        statusCode: 422,
        data: <String, dynamic>{'status': false, 'message': 'validation failed'},
      ),
    );

    final model = ErrorModel.fromDioException(exception);

    expect(model.message, 'validation failed');
    expect(model.toJson(), <String, dynamic>{'status': false, 'message': 'validation failed'});
  });

  test('fromDioException turns a connection error into a readable message', () {
    final exception = DioException(
      requestOptions: RequestOptions(path: 'home/index'),
      type: DioExceptionType.connectionError,
    );

    final model = ErrorModel.fromDioException(exception);

    expect(model.status, isFalse);
    expect(model.message, 'لا يوجد اتصال بالإنترنت');
  });
}
