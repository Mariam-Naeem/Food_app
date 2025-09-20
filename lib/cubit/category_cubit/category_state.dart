import 'package:food_app/moedls_api/MealDetails.dart';
import 'package:food_app/moedls_api/meals_by_category.dart';

class CategoryState {}

class initialCubitCategory extends CategoryState {}

class SucessCubitCategory extends CategoryState {
 final MealsByCategory meal;
  SucessCubitCategory(this.meal);
}

class errorCubitCategory extends CategoryState {
  final String error;
  errorCubitCategory(this.error);
}
