import 'package:apprefeicoestelas/models/meal.dart';
import 'package:flutter/material.dart';

class Innermealspage extends StatelessWidget {
  final Function(Meal) onFavorite;
  final Function(Meal) isFavorite;

  const Innermealspage(this.onFavorite, this.isFavorite);

  Widget _pageTitles(BuildContext context, String title) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Text(title, style: Theme.of(context).textTheme.titleMedium),
    );
  }

  Widget _listContainers(List<String> list) {
    return Container(
      width: 300,
      height: 300,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 247, 175),
        border: Border.all(color: Colors.yellow),
        borderRadius: BorderRadius.circular(15),
      ),
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.all(10),
      child: ListView.builder(
        itemCount: list.length,
        itemBuilder: (ctx, index) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(list[index]),
            ),
            color: Colors.yellow,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final meal = ModalRoute.of(context)!.settings.arguments as Meal;
    // TODO: implement build
    return Scaffold(
      backgroundColor: Theme.of(context).canvasColor,
      appBar: AppBar(
        title: Text(meal.title.toString(), style: TextStyle(fontSize: 15)),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Container(
              height: 300,
              width: double.infinity,
              child: Image.network(meal.imageUrl.toString(), fit: BoxFit.cover),
            ),
            _pageTitles(context, "Ingredientes"),
            _listContainers(meal.ingredients!),
            _pageTitles(context, "Modo de Preparo"),
            _listContainers(meal.steps!),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amberAccent,
        shape: CircleBorder(),
        onPressed: () => onFavorite(meal),
        child: isFavorite(meal)
            ? Icon(Icons.star, color: Colors.black)
            : Icon(Icons.star_border, color: Colors.black),
      ),
    );
  }
}
