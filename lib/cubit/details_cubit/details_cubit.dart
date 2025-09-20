import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/cubit/details_cubit/details_cubit_state.dart';
import 'package:food_app/moedls_api/MealDetails.dart';
import 'package:food_app/service/Details_service.dart';

class DetailsCubit extends Cubit<DetailsCubitState> {
  DetailsCubit() : super(initialCubitDetails());
  final DetailsService mealDetails = DetailsService();
  Future<void> GetDetailsOfItem(String id) async {
    emit(initialCubitDetails());
    try {
      final response = await mealDetails.getDetailsService(id);
       final meal = response.meals.first;
      emit(SucessCubitDetails(meal));
    } catch (e) {
      emit(errorCubitDetails(e.toString()));
    }
  }

}
