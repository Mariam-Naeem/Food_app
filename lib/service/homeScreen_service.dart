

import 'package:food_app/moedls_api/categoryModel.dart';
import 'package:food_app/moedls_api/meals_by_category.dart';
import 'package:food_app/service/api_endPoint.dart';
import 'package:food_app/service/dio.dart';

class HomeScreenServices {
  getHeadCategories() async {
    try {
      final response = await DioHelper().getRequest(
        endpoint: ApiEndpoints.categories,
        query: {},
      );
      if (response != null && response.statusCode == 200) {
        Categories categories = Categories.fromJson(response.data);
        return categories;
      }
    } catch (e) {
      Future.error(e.toString());
    }
  }

  getcardbyCountry() async {
    try {
      final response = await DioHelper().getRequest(
        endpoint: ApiEndpoints.byCountry,
        query: {},
      );
      if (response != null && response.statusCode == 200) {
        MealsByCategory meals = MealsByCategory.fromJson(response.data);
        return meals;
      }
    } catch (e) {
      Future.error(e.toString());
    }
  }
}
