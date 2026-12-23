import 'package:dio/dio.dart';

/// The shape the API uses for a failed request: `{"status": false, "message": "..."}`.
///
/// Cubits already read `response['status']` and `response['message']`, so a
/// network failure is turned into the same map shape instead of an exception.
class ErrorModel {
  final String message;
  final bool status;

  const ErrorModel({required this.message, this.status = false});

  factory ErrorModel.fromJson(Map<String, dynamic> json) {
    return ErrorModel(
      message: json['message'] as String? ?? 'حدث خطأ غير متوقع',
      status: json['status'] as bool? ?? false,
    );
  }

  factory ErrorModel.fromDioException(DioException exception) {
    final type = exception.type;

    if (type == DioExceptionType.connectionTimeout ||
        type == DioExceptionType.sendTimeout ||
        type == DioExceptionType.receiveTimeout) {
      return const ErrorModel(message: 'انتهت مهلة الاتصال بالسيرفر، حاول مرة أخرى');
    }

    if (type == DioExceptionType.badResponse) {
      final data = exception.response?.data;
      if (data is Map && data['message'] is String) {
        return ErrorModel(message: data['message'] as String);
      }
      return ErrorModel(
        message: 'خطأ في السيرفر (${exception.response?.statusCode ?? 'غير معروف'})',
      );
    }

    if (type == DioExceptionType.connectionError) {
      return const ErrorModel(message: 'لا يوجد اتصال بالإنترنت');
    }

    if (type == DioExceptionType.badCertificate) {
      return const ErrorModel(message: 'شهادة السيرفر غير صالحة');
    }

    if (type == DioExceptionType.cancel) {
      return const ErrorModel(message: 'تم إلغاء الطلب');
    }

    return const ErrorModel(message: 'حدث خطأ غير متوقع، حاول مرة أخرى');
  }

  Map<String, dynamic> toJson() => {'status': status, 'message': message};
}
