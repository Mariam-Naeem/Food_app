
import 'package:food_app/moedls_api/categoryModel.dart';
import 'package:food_app/moedls_api/meals_by_category.dart';

class CubitState {}

class initialState extends CubitState {}

class ScuessState extends CubitState {
  final Categories category;
  ScuessState(this.category);
}

class errorState extends CubitState {
  final String error;
  errorState(this.error);
}



