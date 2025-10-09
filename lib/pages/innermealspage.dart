import 'package:apprefeicoestelas/models/meal.dart';
import 'package:flutter/material.dart';

class Innermealspage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final meal = ModalRoute.of(context)!.settings.arguments as Meal;
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: Text(meal.title.toString())),
      body: Center(child: Text(meal.title.toString())),
    );
  }
}
