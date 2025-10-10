import 'package:apprefeicoestelas/models/category.dart';
import 'package:apprefeicoestelas/utils/appRoutes.dart';
import 'package:flutter/material.dart';

class Categoryitem extends StatelessWidget {
  final Category? category;

  const Categoryitem({this.category});

  void _selected(BuildContext context) {
    /* Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) {
          return Mealspage();
        },
      ),
    );*/

    //vai para a página e envia o argument
    Navigator.of(context).pushNamed(Approutes.MEALS, arguments: category);
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return InkWell(
      onTap: () => _selected(context),
      borderRadius: BorderRadius.circular(15),
      splashColor: const Color.fromARGB(45, 0, 0, 0),
      child: Container(
        padding: const EdgeInsets.all(15),
        child: Text(category!.title.toString()),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          //cria um gradiante de cores
          gradient: LinearGradient(
            // ignore: deprecated_member_use
            colors: [category!.color!.withOpacity(0.5), category!.color!],
            begin: Alignment.bottomRight,
            end: Alignment.topLeft,
          ),
        ),
      ),
    );
  }
}
