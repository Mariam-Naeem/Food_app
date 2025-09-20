// To parse this JSON data, do
//
//     final mealDetails = mealDetailsFromJson(jsonString);

import 'dart:convert';

MealDetails mealDetailsFromJson(String str) =>
    MealDetails.fromJson(json.decode(str));

String mealDetailsToJson(MealDetails data) => json.encode(data.toJson());

class MealDetails {
  List<Meal> meals;

  MealDetails({
    required this.meals,
  });

  factory MealDetails.fromJson(Map<String, dynamic> json) => MealDetails(
        meals: List<Meal>.from(json["meals"].map((x) => Meal.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "meals": List<dynamic>.from(meals.map((x) => x.toJson())),
      };
}

class Meal {
  String idMeal;
  String strMeal;
  String? strCategory;
  String? strArea;
  String? strInstructions;
  String? strMealThumb;
  String? strTags;
  String? strYoutube;

  // هنا لو عاوزة تعملي ingredients وال measures كلهم
  List<String?> ingredients;
  List<String?> measures;

  Meal({
    required this.idMeal,
    required this.strMeal,
    this.strCategory,
    this.strArea,
    this.strInstructions,
    this.strMealThumb,
    this.strTags,
    this.strYoutube,
    required this.ingredients,
    required this.measures,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    List<String?> ingredients = [];
    List<String?> measures = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json["strIngredient$i"];
      final measure = json["strMeasure$i"];
      if (ingredient != null && ingredient.toString().isNotEmpty) {
        ingredients.add(ingredient);
        measures.add(measure);
      }
    }

    return Meal(
      idMeal: json["idMeal"],
      strMeal: json["strMeal"],
      strCategory: json["strCategory"],
      strArea: json["strArea"],
      strInstructions: json["strInstructions"],
      strMealThumb: json["strMealThumb"],
      strTags: json["strTags"],
      strYoutube: json["strYoutube"],
      ingredients: ingredients,
      measures: measures,
    );
  }

  Map<String, dynamic> toJson() {
    final data = {
      "idMeal": idMeal,
      "strMeal": strMeal,
      "strCategory": strCategory,
      "strArea": strArea,
      "strInstructions": strInstructions,
      "strMealThumb": strMealThumb,
      "strTags": strTags,
      "strYoutube": strYoutube,
    };

    for (int i = 0; i < ingredients.length; i++) {
      data["strIngredient${i + 1}"] = ingredients[i];
      data["strMeasure${i + 1}"] = measures[i];
    }

    return data;
  }
}
