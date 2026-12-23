import 'package:vcare/core/api/api_consumer.dart';
import 'package:vcare/core/api/end_points.dart';

/// A local [ApiConsumer] that answers with sample data in the same shape the
/// VCare API uses, so the whole app can be opened and clicked through while
/// the original backend is offline.
class DemoApiConsumer implements ApiConsumer {
  DemoApiConsumer({this.latency = const Duration(milliseconds: 400)});

  /// A small delay so loading states behave like a real request.
  final Duration latency;

  static const List<Map<String, dynamic>> _doctors = <Map<String, dynamic>>[
    <String, dynamic>{
      'id': 1,
      'name': 'Dr. Mona Adel',
      'email': 'mona.adel@vcare.app',
      'speciality': 'Cardiology',
      'city_id': '7',
      'city': 'Cairo',
      'fee': 300,
    },
    <String, dynamic>{
      'id': 2,
      'name': 'Dr. Karim Fathy',
      'email': 'karim.fathy@vcare.app',
      'speciality': 'Orthopedics',
      'city_id': '7',
      'city': 'Cairo',
      'fee': 250,
    },
    <String, dynamic>{
      'id': 3,
      'name': 'Dr. Salma Nabil',
      'email': 'salma.nabil@vcare.app',
      'speciality': 'Dermatology',
      'city_id': '7',
      'city': 'Giza',
      'fee': 200,
    },
    <String, dynamic>{
      'id': 4,
      'name': 'Dr. Youssef Amin',
      'email': 'youssef.amin@vcare.app',
      'speciality': 'Pediatrics',
      'city_id': '1',
      'city': 'Alexandria',
      'fee': 180,
    },
    <String, dynamic>{
      'id': 5,
      'name': 'Dr. Nour Hassan',
      'email': 'nour.hassan@vcare.app',
      'speciality': 'Neurology',
      'city_id': '1',
      'city': 'Alexandria',
      'fee': 350,
    },
    <String, dynamic>{
      'id': 6,
      'name': 'Dr. Omar Sherif',
      'email': 'omar.sherif@vcare.app',
      'speciality': 'Dentistry',
      'city_id': '7',
      'city': 'Cairo',
      'fee': 150,
    },
  ];

  static const Map<String, dynamic> _profile = <String, dynamic>{
    'id': 1,
    'name': 'Ahmed Radwan',
    'email': 'demo@vcare.app',
    'phone': '01000000000',
    'gender': 0,
  };

  Map<String, dynamic> _ok(String message, [dynamic data]) => <String, dynamic>{
        'status': true,
        'message': message,
        if (data != null) 'data': data,
      };

  Map<String, dynamic> _fail(String message) => <String, dynamic>{
        'status': false,
        'message': message,
      };

  Future<Map<String, dynamic>> _answer(Map<String, dynamic> body) async {
    if (latency > Duration.zero) {
      await Future<void>.delayed(latency);
    }
    return body;
  }

  @override
  Future<dynamic> get(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    switch (path) {
      case EndPoints.homeIndex:
        return _answer(_ok('ok', _doctors));
      case EndPoints.doctorSearch:
        final name = (queryParameters?['name'] ?? '').toString().toLowerCase();
        final matches = _doctors
            .where((doctor) => (doctor['name'] as String).toLowerCase().contains(name))
            .toList();
        return _answer(_ok('ok', matches));
      case EndPoints.doctorFilter:
        final city = (queryParameters?['city'] ?? '').toString();
        final matches = _doctors.where((doctor) => doctor['city_id'] == city).toList();
        return _answer(_ok('ok', matches));
      case EndPoints.userProfile:
        return _answer(_ok('ok', _profile));
      default:
        return _answer(_fail('هذا المسار غير متاح في النسخة التجريبية'));
    }
  }

  @override
  Future<dynamic> post(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    final body = data is Map ? data : const <String, dynamic>{};

    switch (path) {
      case EndPoints.login:
        final email = (body['email'] ?? '').toString().trim();
        final password = (body['password'] ?? '').toString();
        if (email.isEmpty || password.isEmpty) {
          return _answer(_fail('من فضلك أدخل البريد الإلكتروني وكلمة السر'));
        }
        return _answer(_ok('تم تسجيل الدخول بنجاح', <String, dynamic>{'token': 'demo-token'}));
      case EndPoints.register:
        return _answer(_ok('تم إنشاء الحساب بنجاح', <String, dynamic>{'token': 'demo-token'}));
      case EndPoints.appointmentStore:
        final doctorId = (body['doctor_id'] ?? '').toString();
        if (doctorId.isEmpty) {
          return _answer(_fail('اختر طبيباً أولاً'));
        }
        return _answer(_ok('تم حجز الموعد بنجاح'));
      case EndPoints.userUpdate:
        return _answer(_ok('تم تحديث البيانات بنجاح'));
      default:
        return _answer(_fail('هذا المسار غير متاح في النسخة التجريبية'));
    }
  }

  @override
  Future<dynamic> patch(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    return _answer(_fail('هذا المسار غير متاح في النسخة التجريبية'));
  }

  @override
  Future<dynamic> delete(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    return _answer(_fail('هذا المسار غير متاح في النسخة التجريبية'));
  }
}
