import 'package:vcare/core/api/api_consumer.dart';
import 'package:vcare/core/api/end_points.dart';

class ProfileRepo {
  final ApiConsumer api;

  ProfileRepo(this.api);

  Future<dynamic> getProfile(String token) async {
    final response = await api.get(
      EndPoints.userProfile,
      headers: {'Authorization': 'Bearer $token'},
    );
    return response;
  }

  Future<dynamic> updateProfile({
    required String name,
    required String email,
    required String phone,
    required String token,
  }) async {
    final response = await api.post(
      EndPoints.userUpdate,
      data: {
        'name': name,
        'email': email,
        'phone': phone,
      },
      headers: {'Authorization': 'Bearer $token'},
    );
    return response;
  }
}