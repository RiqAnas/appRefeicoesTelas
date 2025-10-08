import 'package:apprefeicoestelas/models/category.dart';
import 'package:flutter/material.dart';

class Categoryitem extends StatelessWidget {
  final Category? category;

  const Categoryitem({this.category});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(15),
      ),
      shadowColor: category!.color!,
      child: Container(
        padding: const EdgeInsets.all(15),
        child: Text(category!.title.toString()),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          //cria um gradiante de cores
          gradient: LinearGradient(
            // ignore: deprecated_member_use
            colors: [category!.color!.withOpacity(0.5), category!.color!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
    );
  }
}
