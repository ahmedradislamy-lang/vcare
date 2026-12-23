import 'package:vcare/core/api/api_consumer.dart';
import 'package:vcare/core/api/end_points.dart';

class AppointmentRepo {
  final ApiConsumer api;

  AppointmentRepo(this.api);

  Future<dynamic> bookAppointment({
    required String doctorId,
    required String startTime,
    required String token,
    String? notes,
  }) async {
    final response = await api.post(
      EndPoints.appointmentStore,
      data: {
        'doctor_id': doctorId,
        'start_time': startTime,
        if (notes != null) 'notes': notes,
      },
      headers: {'Authorization': 'Bearer $token'},
    );
    return response;
  }
}