
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/cubit/cubit_state.dart';
import 'package:food_app/cubit/home_cubit.dart';
import 'package:food_app/moedls_api/categoryModel.dart';
import 'package:food_app/router/appRouter.dart';
import 'package:food_app/widget/card_bloc_builder.dart';
import 'package:food_app/widget/space.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔹 AppBar متظبط
      appBar: AppBar(
        title: const Text(
          'Welcome to Food App 🍔',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.green[400],
        elevation: 0,
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 🔹 Title
          Center(
            child: Text(
              'Find Your Food',
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),

          heightSpace(20),

          // 🔹 Search Box
          TextFormField(
            readOnly: true,
            onTap: () => GoRouter.of(context).pushNamed(AppRoute.searchScreen),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              hintText: 'Search Food',
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          heightSpace(24),

          // 🔹 Categories Section
          Text(
            "Categories",
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          heightSpace(12),

          BlocBuilder<HomeCubit, CubitState>(
            builder: (context, state) {
              if (state is initialState) {
                return const Center(
                    child: CircularProgressIndicator(color: Colors.green));
              } else if (state is ScuessState) {
                Categories categories1 = state.category;
                return SizedBox(
                  height: 130,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemCount: categories1.categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final category = categories1.categories![index];
                      return InkWell(
                        onTap: () {
                          GoRouter.of(context).pushNamed(
                            AppRoute.categoryScreen,
                            extra: category.strCategory,
                          );
                        },
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          color: Colors.white,
                          child: Container(
                            width: 100,
                            padding: const EdgeInsets.all(12),
                            child: Center(
                              child: Text(
                                category.strCategory ?? "",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp,
                                  color: Colors.green[700],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              } else {
                return const Text('No data found');
              }
            },
          ),

          heightSpace(20),

          // 🔹 Meals Section (CardBlocBuilder)
          Text(
            "Popular Meals",
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          heightSpace(12),

          CardBlocBuilder(),
        ],
      ),
    );
  }
}
