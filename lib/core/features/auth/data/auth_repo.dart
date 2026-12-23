import 'package:vcare/core/api/api_consumer.dart';
import 'package:vcare/core/api/end_points.dart';

class AuthRepo {
  final ApiConsumer api;

  AuthRepo(this.api);

  Future<dynamic> login({
    required String email,
    required String password,
  }) async {
    final response = await api.post(
      EndPoints.login,
      data: {
        'email': email,
        'password': password,
      },
    );
    return response;
  }

  Future<dynamic> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String passwordConfirmation,
    required int gender,
  }) async {
    final response = await api.post(
      EndPoints.register,
      data: {
        'name': name,
        'email': email,
        'phone': phone,
        'password': password,
        'password_confirmation': passwordConfirmation,
        'gender': gender,
      },
    );
    return response;
  }
}
