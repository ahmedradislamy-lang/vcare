import 'package:flutter_test/flutter_test.dart';
import 'package:vcare/core/api/demo_api_consumer.dart';
import 'package:vcare/core/api/end_points.dart';

void main() {
  final api = DemoApiConsumer(latency: Duration.zero);

  test('the home endpoint returns the sample doctors', () async {
    final response = await api.get(EndPoints.homeIndex) as Map<String, dynamic>;

    expect(response['status'], isTrue);
    expect(response['data'], hasLength(6));
  });

  test('search filters the sample doctors by name', () async {
    final response = await api.get(
      EndPoints.doctorSearch,
      queryParameters: <String, dynamic>{'name': 'mona'},
    ) as Map<String, dynamic>;

    final doctors = response['data'] as List<dynamic>;

    expect(doctors, hasLength(1));
    expect((doctors.single as Map)['name'], 'Dr. Mona Adel');
  });

  test('filter returns only the doctors in the chosen city', () async {
    final response = await api.get(
      EndPoints.doctorFilter,
      queryParameters: <String, dynamic>{'city': '1'},
    ) as Map<String, dynamic>;

    final doctors = (response['data'] as List<dynamic>).cast<Map<String, dynamic>>();

    expect(doctors, hasLength(2));
    expect(doctors.every((doctor) => doctor['city_id'] == '1'), isTrue);
  });

  test('login returns a demo token', () async {
    final response = await api.post(
      EndPoints.login,
      data: <String, dynamic>{'email': 'demo@vcare.app', 'password': 'demo'},
    ) as Map<String, dynamic>;

    expect(response['status'], isTrue);
    expect((response['data'] as Map)['token'], 'demo-token');
  });

  test('login rejects an empty password', () async {
    final response = await api.post(
      EndPoints.login,
      data: <String, dynamic>{'email': 'demo@vcare.app', 'password': ''},
    ) as Map<String, dynamic>;

    expect(response['status'], isFalse);
  });

  test('booking needs a doctor id', () async {
    final response = await api.post(
      EndPoints.appointmentStore,
      data: <String, dynamic>{'doctor_id': '', 'start_time': '2026-01-01 10:00:00'},
    ) as Map<String, dynamic>;

    expect(response['status'], isFalse);
  });

  test('an unknown path reports an error instead of throwing', () async {
    final response = await api.get('unknown/path') as Map<String, dynamic>;

    expect(response['status'], isFalse);
  });
}
