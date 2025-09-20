import 'package:food_app/moedls_api/MealDetails.dart';

class DetailsCubitState {}

class initialCubitDetails extends DetailsCubitState {}

class SucessCubitDetails extends DetailsCubitState {
  final Meal meal;
  SucessCubitDetails(this.meal);
}

class errorCubitDetails extends DetailsCubitState {
  final String error;
  errorCubitDetails(this.error);
}
