import 'package:apprefeicoestelas/models/category.dart';
import 'package:flutter/material.dart';

class Mealspage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    //vai pegar aquilo que é enviado pelo arguments do navigator
    final category = ModalRoute.of(context)!.settings.arguments as Category;

    final appbar = AppBar(
      centerTitle: true,
      title: Text(category.title!),
      backgroundColor: Theme.of(context).primaryColor,
    );

    return Scaffold(appBar: appbar, body: SingleChildScrollView());
  }
}
