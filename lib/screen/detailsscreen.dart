
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/cubit/details_cubit/details_cubit.dart';
import 'package:food_app/cubit/details_cubit/details_cubit_state.dart';

class Detailsscreen extends StatelessWidget {
  final String id;
  const Detailsscreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Meal Details"),
        backgroundColor: Colors.green[400],
        elevation: 0,
      ),
      body: BlocBuilder<DetailsCubit, DetailsCubitState>(
        builder: (context, state) {
          if (state is initialCubitDetails) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is SucessCubitDetails) {
            final meal = state.meal;
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // صورة الوجبة
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    meal.strMealThumb ?? "",
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 16),

                // اسم الوجبة
                Text(
                  meal.strMeal,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 24),

                // عنوان Instructions
                Text(
                  "Instructions",
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.green[700],
                  ),
                ),
                const SizedBox(height: 10),

                // نص Instructions
                Text(
                  meal.strInstructions ?? "",
                  style: TextStyle(
                    fontSize: 16.sp,
                    height: 1.6, // المسافة بين السطور
                    color: Colors.black87,
                  ),
                ),
              ],
            );
          } else if (state is errorCubitDetails) {
            return Center(child: Text("Error: ${state.error}"));
          }
          return const SizedBox();
        },
      ),
    );
  }
}

