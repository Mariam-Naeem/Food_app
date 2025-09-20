import 'package:food_app/moedls_api/MealDetails.dart';

class SearchCubitState {}

class initialSearchState extends SearchCubitState {}
class loadingSearchState extends SearchCubitState {}
class sucessSearchState extends SearchCubitState {
 final List<Meal> meals;
  sucessSearchState(this.meals);
}

class errorSearchState extends SearchCubitState {
  final error;
  errorSearchState(this.error);
}
