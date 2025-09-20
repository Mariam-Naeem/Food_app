import 'package:food_app/moedls_api/MealDetails.dart';
import 'package:food_app/service/api_endPoint.dart';
import 'package:food_app/service/dio.dart';

class DetailsService {
  getDetailsService(String query) async {
    try {
      final response = await DioHelper().getRequest(
        endpoint: ApiEndpoints.mealDetails,
        query: {"i": query},
      );
      if (response != null && response.statusCode == 200) {
        MealDetails mealDetails = MealDetails.fromJson(response.data);
        return mealDetails;
      } else {
        throw Exception("Failed to load meal details");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
