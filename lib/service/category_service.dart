import 'package:food_app/moedls_api/meals_by_category.dart';
import 'package:food_app/service/api_endPoint.dart';
import 'package:food_app/service/dio.dart';

class CategoryService {
   getServiceAll(String name) async {
    try {
      final response = await DioHelper().getRequest(
        endpoint: ApiEndpoints.mealsByCategory,
        query: {"c":name},
      );
      if (response != null && response.statusCode == 200) {
        MealsByCategory mealsByCategory = MealsByCategory.fromJson(response.data);
        return mealsByCategory;
      }
    } catch (e) {
      Future.error(e.toString());
    }
  }
}