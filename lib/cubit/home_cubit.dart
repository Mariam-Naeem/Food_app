import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/cubit/cubit_state.dart';

import 'package:food_app/service/homeScreen_service.dart';

class HomeCubit extends Cubit<CubitState> {
  HomeCubit() : super(initialState());
  final HomeScreenServices homeScreenServices = HomeScreenServices();
  Future<void> getHeadCategory() async {
    try {
      final response = await homeScreenServices.getHeadCategories();
      emit(ScuessState(response));
    } catch (e) {
      emit(errorState(e.toString()));
    }
  }

}