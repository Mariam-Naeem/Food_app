import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/cubit/cubit_country_stste.dart';
import 'package:food_app/service/homeScreen_service.dart';

class CubitByCountry extends Cubit<CubitCountryStste> {
  CubitByCountry() : super(initialLoadingState());
  final HomeScreenServices homeScreenServices = HomeScreenServices();
  Future<void> getBycountry() async {
    try {
      final response = await homeScreenServices.getcardbyCountry();
      emit(sucessCountryState(response));
    } catch (e) {
      emit(errorCountryState(e.toString()));
    }
  }

 
}
