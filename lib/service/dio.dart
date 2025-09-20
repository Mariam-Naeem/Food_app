import 'package:dio/dio.dart';
import 'package:food_app/service/api_endPoint.dart';


class DioHelper {
  final dio = Dio(BaseOptions(baseUrl:ApiEndpoints.baseUri));

  Future<Response?> getRequest({
    required String endpoint,
    required Map<String, dynamic> query,
  }) async {
    try {
      Response response = await dio.get(endpoint, queryParameters: query);
      return response;

    } catch (e) {}
  }
}
