// To parse this JSON data, do
//
//     final mealsByCategory = mealsByCategoryFromJson(jsonString);

import 'dart:convert';

MealsByCategory mealsByCategoryFromJson(String str) => MealsByCategory.fromJson(json.decode(str));

String mealsByCategoryToJson(MealsByCategory data) => json.encode(data.toJson());

class MealsByCategory {
    List<Meal> meals;

    MealsByCategory({
        required this.meals,
    });

    factory MealsByCategory.fromJson(Map<String, dynamic> json) => MealsByCategory(
        meals: List<Meal>.from(json["meals"].map((x) => Meal.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "meals": List<dynamic>.from(meals.map((x) => x.toJson())),
    };
}

class Meal {
    String strMeal;
    String strMealThumb;
    String idMeal;

    Meal({
        required this.strMeal,
        required this.strMealThumb,
        required this.idMeal,
    });

    factory Meal.fromJson(Map<String, dynamic> json) => Meal(
        strMeal: json["strMeal"],
        strMealThumb: json["strMealThumb"],
        idMeal: json["idMeal"],
    );

    Map<String, dynamic> toJson() => {
        "strMeal": strMeal,
        "strMealThumb": strMealThumb,
        "idMeal": idMeal,
    };
}
