import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/cubit/cubit_by_country.dart';
import 'package:food_app/cubit/cubit_country_stste.dart';
import 'package:food_app/cubit/cubit_state.dart';
import 'package:food_app/cubit/home_cubit.dart';
import 'package:food_app/moedls_api/MealDetails.dart';
import 'package:food_app/moedls_api/categoryModel.dart';
import 'package:food_app/moedls_api/meals_by_category.dart';
import 'package:food_app/router/appRouter.dart';
import 'package:food_app/widget/space.dart';
import 'package:go_router/go_router.dart';

class CardBlocBuilder extends StatelessWidget {
  const CardBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CubitByCountry, CubitCountryStste>(
      builder: (context, state) {
        if (state is initialLoadingState) {
          return CircularProgressIndicator(
            color: const Color.from(alpha: 1, red: 0, green: 0, blue: 0),
          );
        } else if (state is sucessCountryState) {
          MealsByCategory mealsByCategory = state.mealsByCategory;
          return SizedBox(
            // height: 120,
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              scrollDirection: Axis.vertical,
              shrinkWrap: true,
              physics: BouncingScrollPhysics(),
              itemCount: mealsByCategory.meals.length,
              itemBuilder: (context, index) {
                final itemsOject = mealsByCategory.meals![index];

                return InkWell(
                  onTap: () {
                    GoRouter.of(context).pushNamed(
                      AppRoute.detailsScreen,
                      extra: itemsOject.idMeal,
                    );
                  },
                  child: Card(
                    shape: BeveledRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipOval(
                          child: Image.network(
                            itemsOject.strMealThumb,
                            fit: BoxFit.fill,
                            width: 100,
                            height: 70,
                          ),
                        ),
                        heightSpace(5),
                        Text(itemsOject.strMeal),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        } else {
          return Text('state is: ${state.runtimeType}');
        }
      },
    );
  }
}
