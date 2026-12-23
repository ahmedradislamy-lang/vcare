import 'package:vcare/core/api/api_consumer.dart';
import 'package:vcare/core/api/end_points.dart';

class DoctorRepo {
  final ApiConsumer api;

  DoctorRepo(this.api);

  Future<dynamic> searchDoctor(String name) async {
    final response = await api.get(
      EndPoints.doctorSearch,
      queryParameters: {'name': name},
    );
    return response;
  }

  Future<dynamic> filterDoctors(String cityId) async {
    final response = await api.get(
      EndPoints.doctorFilter,
      queryParameters: {'city': cityId},
    );
    return response;
  }
}