import 'package:apprefeicoestelas/utils/complexity.dart';
import 'package:apprefeicoestelas/utils/cost.dart';
import 'package:flutter/material.dart';

class Meal {
  final String? id;
  final List<String>? categories;
  final String? title;
  final Cost cost;
  final Complexity complexity;
  final String? imageUrl;
  final int? duration;
  final List<String>? ingredients;
  final List<String>? steps;
  final bool? isGlutenFree;
  final bool? isVegan;
  final bool? isVegetarian;
  final bool? isLactoseFree;

  const Meal({
    @required this.id,
    @required this.categories,
    @required this.title,
    required this.cost,
    required this.complexity,
    @required this.duration,
    @required this.imageUrl,
    @required this.ingredients,
    @required this.steps,
    @required this.isGlutenFree,
    @required this.isVegan,
    @required this.isVegetarian,
    @required this.isLactoseFree,
  });

  String get complexityTxt {
    switch (complexity) {
      case Complexity.simple:
        return "Simples";
      case Complexity.medium:
        return "Médio";
      case Complexity.difficult:
        return "Dificil";
    }
  }

  String get costTxt {
    switch (cost) {
      case Cost.cheap:
        return "Barato";
      case Cost.fair:
        return "Justo";
      case Cost.expensive:
        return "Caro";
    }
  }
}
