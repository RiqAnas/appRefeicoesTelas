import 'package:apprefeicoestelas/components/mealItem.dart';
import 'package:apprefeicoestelas/models/category.dart';
import 'package:apprefeicoestelas/models/meal.dart';
import 'package:flutter/material.dart';

class Mealspage extends StatelessWidget {
  final List<Meal>? meals;

  const Mealspage(this.meals);

  @override
  Widget build(BuildContext context) {
    //vai pegar aquilo que é enviado pelo arguments do navigator
    final category = ModalRoute.of(context)!.settings.arguments as Category;

    //fez um filter(where) para que se baseasse no id da categoria entregue na ModalRoute
    //a partir disso, verificou se o meal.cantegories (uma lista), contém o id dessa categoria,
    //se sim, estará na lista
    final categoryMeals = meals!.where((meal) {
      return meal.categories!.contains(category.id);
    }).toList();

    final appbar = AppBar(
      centerTitle: true,
      title: Text(category.title!),
      backgroundColor: Theme.of(context).primaryColor,
    );

    return Scaffold(
      appBar: appbar,
      backgroundColor: Theme.of(context).canvasColor,
      body: Center(
        child: ListView.builder(
          itemCount: categoryMeals.length,
          itemBuilder: (context, index) {
            return Mealitem(meal: categoryMeals[index]);
          },
        ),
      ),
    );
  }
}
