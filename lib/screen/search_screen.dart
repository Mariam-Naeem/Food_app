import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/cubit/search_cubit/search_cubit.dart';
import 'package:food_app/cubit/search_cubit/search_cubit_state.dart';
import 'package:food_app/moedls_api/MealDetails.dart';
import 'package:food_app/router/appRouter.dart';
import 'package:go_router/go_router.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String name = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: TextFormField(
          onChanged: (value) {
            name = value;
            if (name.length > 1) {
              context.read<SearchCubit>().getItemsByName(name);
            } else if (name.length == 1) {
              context.read<SearchCubit>().getItemsByFirstLetter(name);
            }
          },
          decoration: InputDecoration(
            hintText: "Search Food...",
            prefixIcon: const Icon(Icons.search, color: Colors.black54),
            filled: true,
            fillColor: Colors.grey[200],
            contentPadding: const EdgeInsets.symmetric(
              vertical: 0,
              horizontal: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: BlocBuilder<SearchCubit, SearchCubitState>(
          builder: (context, state) {
            if (state is loadingSearchState) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.green),
              );
            } else if (state is sucessSearchState) {
              final List<Meal> meals = state.meals;

              if (meals.isEmpty) {
                return const Center(
                  child: Text(
                    "No meals found",
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                );
              }

              return ListView.separated(
                itemCount: meals.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final meal = meals[index];
                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          meal.strMealThumb ?? "",
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(
                        meal.strMeal,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        "Tap to see details",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      onTap: () {
                        GoRouter.of(
                          context,
                        ).pushNamed(AppRoute.detailsScreen, extra: meal.idMeal);
                      },
                    ),
                  );
                },
              );
            } else if (state is errorSearchState) {
              return Center(child: Text("Error: ${state.error}"));
            }
            return const SizedBox(); // initial state
          },
        ),
      ),
    );
  }
}
