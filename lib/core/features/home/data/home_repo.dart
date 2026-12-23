import 'package:vcare/core/api/api_consumer.dart';
import 'package:vcare/core/api/end_points.dart';

class HomeRepo {
  final ApiConsumer api;

  HomeRepo(this.api);

  Future<dynamic> getHomeData(String token) async {
    final response = await api.get(
      EndPoints.homeIndex,
      headers: {'Authorization': 'Bearer $token'},
    );
    return response;
  }
}