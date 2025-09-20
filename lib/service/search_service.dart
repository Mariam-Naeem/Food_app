import 'package:dio/dio.dart';
import 'package:food_app/moedls_api/MealDetails.dart';
import 'package:food_app/service/api_endPoint.dart';
import 'package:food_app/service/dio.dart';

class SearchService {
  getByname(String name) async {
    try {
      final response = await DioHelper().getRequest(
        endpoint: ApiEndpoints.searchByName,
        query: {"s": name},
      );
      if (response != null && response.statusCode == 200) {
        MealDetails mealDetailsByName = MealDetails.fromJson(response.data);
        return mealDetailsByName;
      } else {
        throw Exception("Failed to load meal details");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
  getByFirstYear(String firstletter) async {
    try {
      final response = await DioHelper().getRequest(
        endpoint: ApiEndpoints.searchByFirstLetter,
        query: {"f": firstletter},
      );
      if (response != null && response.statusCode == 200) {
        MealDetails mealDetailsbyFirstLetter = MealDetails.fromJson(
          response.data,
        );
        return mealDetailsbyFirstLetter;
      } else {
        throw Exception("Failed to load meal details");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
