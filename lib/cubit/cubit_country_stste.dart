import 'package:food_app/moedls_api/meals_by_category.dart';

class CubitCountryStste {}

class initialLoadingState extends CubitCountryStste {}

class sucessCountryState extends CubitCountryStste {
  final MealsByCategory mealsByCategory;
  sucessCountryState(this.mealsByCategory);
}

class errorCountryState extends CubitCountryStste {
  final String error;
  errorCountryState(this.error);
}
