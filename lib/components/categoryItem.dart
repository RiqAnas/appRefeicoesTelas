import 'package:apprefeicoestelas/models/category.dart';
import 'package:flutter/material.dart';

class Categoryitem extends StatelessWidget {
  final Category? category;

  const Categoryitem({this.category});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      child: Card(child: Text(category!.title.toString()), elevation: 1),
    );
  }
}
