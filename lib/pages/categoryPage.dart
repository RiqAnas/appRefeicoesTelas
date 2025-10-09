import 'package:flutter/material.dart';
import 'package:apprefeicoestelas/components/categoryItem.dart';
import 'package:apprefeicoestelas/data/dummy_data.dart';

class Categorypage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    //sliver = área com scroll
    return GridView(
      padding: const EdgeInsets.all(10),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        //extensão de cada elemento
        maxCrossAxisExtent: 200,
        childAspectRatio: 3 / 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
      ),
      children: DUMMY_CATEGORIES.map((cat) {
        return Categoryitem(category: cat);
      }).toList(),
    );
  }
}
