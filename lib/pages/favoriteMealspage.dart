import 'package:apprefeicoestelas/components/mealItem.dart';
import 'package:apprefeicoestelas/models/meal.dart';
import 'package:flutter/material.dart';

class Favoritemealspage extends StatelessWidget {
  final List<Meal> favorites;

  const Favoritemealspage(this.favorites);

  @override
  Widget build(BuildContext context) {
    if (favorites.isEmpty) {
      return Center(
        child: Text(
          "Favoritos",
          style: Theme.of(context).textTheme.titleMedium,
        ),
      );
    } else {
      return ListView.builder(
        itemBuilder: (ctx, index) {
          return Mealitem(meal: favorites[index]);
        },
        itemCount: favorites.length,
      );
    }
  }
}
