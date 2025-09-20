import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/cubit/category_cubit/category_state.dart';
import 'package:food_app/cubit/cubit_country_stste.dart';
import 'package:food_app/service/category_service.dart';
import 'package:food_app/service/homeScreen_service.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit() : super(initialCubitCategory());
  final CategoryService categoryService = CategoryService();
  Future<void> getBycountry(String name) async {
    try {
      final response = await categoryService.getServiceAll(name);
      emit(SucessCubitCategory(response));
    } catch (e) {
      emit(errorCubitCategory(e.toString()));
    }
  }
    
}
