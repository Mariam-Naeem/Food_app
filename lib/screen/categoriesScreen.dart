// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:food_app/cubit/category_cubit/category_cubit.dart';
// import 'package:food_app/cubit/category_cubit/category_state.dart';
// import 'package:food_app/cubit/cubit_by_country.dart';
// import 'package:food_app/moedls_api/MealDetails.dart';
// import 'package:food_app/moedls_api/meals_by_category.dart';
// import 'package:food_app/router/appRouter.dart';
// import 'package:food_app/widget/space.dart';
// import 'package:go_router/go_router.dart';

// class CategoriesScreen extends StatelessWidget {
//   const CategoriesScreen({super.key,required this.name});
//   final String name;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body:  BlocBuilder<CategoryCubit, CategoryState>(
//       builder: (context, state) {
//         if (state is initialCubitCategory) {
//           return Center(
//             child: CircularProgressIndicator(
//               color: const Color.from(alpha: 1, red: 0, green: 0, blue: 0),
//             ),
//           );
//         } else if (state is SucessCubitCategory) {
//           MealsByCategory mealsByCategory = state.meal;
//           return SizedBox(
//             child: GridView.builder(
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//               ),
//               scrollDirection: Axis.vertical,
//               shrinkWrap: true,
//               physics: BouncingScrollPhysics(),
//               itemCount: mealsByCategory.meals.length,
//               itemBuilder: (context, index) {
//                 final itemsOject = mealsByCategory.meals![index];

//                 return InkWell(
//                   onTap: (){
//                     GoRouter.of(context).pushNamed(AppRoute.detailsScreen,extra: itemsOject.idMeal,);
//                   },
//                   child: Card(
//                     shape: BeveledRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     color: Colors.white,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         ClipOval(
//                           child: Image.network(
//                             itemsOject.strMealThumb,
//                             fit: BoxFit.fill,
//                             width: 100,
//                             height: 70,
//                           ),
//                         ),
//                         heightSpace(5),
//                         Text(itemsOject.strMeal),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           );
//         } else {
//           return Text('state is: ${state.runtimeType}');
//         }
//       },
//     ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/cubit/category_cubit/category_cubit.dart';
import 'package:food_app/cubit/category_cubit/category_state.dart';
import 'package:food_app/moedls_api/meals_by_category.dart';
import 'package:food_app/router/appRouter.dart';
import 'package:food_app/widget/space.dart';
import 'package:go_router/go_router.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key, required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: const Color.fromARGB(255, 164, 239, 204),
        elevation: 0,
        centerTitle: true,
      ),
      body: BlocBuilder<CategoryCubit, CategoryState>(
        builder: (context, state) {
          if (state is initialCubitCategory) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.black),
            );
          } else if (state is SucessCubitCategory) {
            MealsByCategory mealsByCategory = state.meal;

            return GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.8,
              ),
              itemCount: mealsByCategory.meals.length,
              itemBuilder: (context, index) {
                final itemsObject = mealsByCategory.meals![index];

                return InkWell(
                  onTap: () {
                    GoRouter.of(context).pushNamed(
                      AppRoute.detailsScreen,
                      extra: itemsObject.idMeal,
                    );
                  },
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          backgroundImage:
                              NetworkImage(itemsObject.strMealThumb),
                          radius: 45,
                          backgroundColor: Colors.grey[200],
                        ),
                        heightSpace(10),
                        Text(
                          itemsObject.strMeal,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else {
            return Center(
                child: Text('state is: ${state.runtimeType}',
                    style: const TextStyle(color: Colors.red)));
          }
        },
      ),
    );
  }
}
