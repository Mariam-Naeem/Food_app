import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/cubit/category_cubit/category_cubit.dart';
import 'package:food_app/cubit/cubit_by_country.dart';
import 'package:food_app/cubit/details_cubit/details_cubit.dart';
import 'package:food_app/cubit/home_cubit.dart';
import 'package:food_app/cubit/search_cubit/search_cubit.dart';
import 'package:food_app/moedls_api/MealDetails.dart';

import 'package:food_app/router/appRouter.dart';
import 'package:food_app/screen/categoriesScreen.dart';
import 'package:food_app/screen/detailsscreen.dart';
import 'package:food_app/screen/first_screen.dart';
import 'package:food_app/screen/home_screen.dart';
import 'package:food_app/screen/search_screen.dart';
import 'package:go_router/go_router.dart';

class GenerateRoute {
  static GoRouter router = GoRouter(
    initialLocation: AppRoute.firstscreen,
    routes: [
      GoRoute(
        path: AppRoute.firstscreen,
        name: AppRoute.firstscreen,
        builder: (context, state) => FirstScreen(),
      ),
      GoRoute(
        path: AppRoute.homeScrren,
        name: AppRoute.homeScrren,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider<CubitByCountry>(
              create: (context) => CubitByCountry()..getBycountry(),
            ),
            BlocProvider<HomeCubit>(
              create: (context) => HomeCubit()..getHeadCategory(),
            ),
          ],
          child: HomeScreen(),
        ),
      ),

      GoRoute(
        path: AppRoute.searchScreen,
        name: AppRoute.searchScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => SearchCubit(),
          child: SearchScreen(),
        ),
      ),

      GoRoute(
        path: AppRoute.detailsScreen,
        name: AppRoute.detailsScreen,
        builder: (context, state) {
          final mealId = state.extra as String;
          return BlocProvider(
            create: (context) => DetailsCubit()..GetDetailsOfItem(mealId),
            child: Detailsscreen(id: mealId),
          );
        },
      ),
      GoRoute(
        path: AppRoute.categoryScreen,
        name: AppRoute.categoryScreen,
        builder: (context, state) {
          final mealName = state.extra as String;
          return BlocProvider(
            create: (context) => CategoryCubit()..getBycountry(mealName),
            child: CategoriesScreen(name: mealName),
          );
        },
      ),
    ],
  );
}
