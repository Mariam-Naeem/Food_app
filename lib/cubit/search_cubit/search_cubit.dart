import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/cubit/search_cubit/search_cubit_state.dart';
import 'package:food_app/service/search_service.dart';

class SearchCubit extends Cubit<SearchCubitState> {
  SearchCubit() : super(initialSearchState());
  Future<void> getItemsByName(String name) async {
    emit(initialSearchState());
    try {
      final response =await  SearchService().getByname(name);
      emit(sucessSearchState(response.meals));
    } catch (e) {
      emit(errorSearchState(e.toString()));
    }
  }
  Future<void> getItemsByFirstLetter(String letter) async {
    emit(initialSearchState());
    try {
      final response =await  SearchService().getByFirstYear(letter);
      emit(sucessSearchState(response.meals));
    } catch (e) {
      emit(errorSearchState(e.toString()));
    }
  }
}
