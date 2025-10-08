import 'package:flutter/material.dart';
import 'package:apprefeicoestelas/components/categoryItem.dart';
import 'package:apprefeicoestelas/data/dummy_data.dart';

class Categorypage extends StatelessWidget {
  appbar(BuildContext context) {
    return AppBar(
      centerTitle: true,
      title: Text("Cozinhar é preciso"),
      backgroundColor: Theme.of(context).primaryColor,
    );
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    //sliver = área com scroll
    return Scaffold(
      appBar: appbar(context),
      body: GridView(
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
      ),
    );
  }
}
