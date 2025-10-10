import 'package:apprefeicoestelas/components/mainDrawer.dart';
import 'package:apprefeicoestelas/models/meal.dart';
import 'package:flutter/material.dart';
import 'categoryPage.dart';
import 'favoriteMealspage.dart';

class Tabspage extends StatefulWidget {
  final List<Meal> favorites;

  const Tabspage(this.favorites);

  @override
  State<Tabspage> createState() => _TabspageState();
}

class _TabspageState extends State<Tabspage> {
  int _selectedPageIndex = 0;

  List<Map<String, Object>>? _pages;

  void initState() {
    super.initState();
    _pages = [
      {'title': 'Cozinhe', 'page': Categorypage()},
      {'title': 'Seus Favoritos', 'page': Favoritemealspage(widget.favorites)},
    ];
  }

  _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Theme.of(context).canvasColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Theme.of(context).primaryColor,
        title: Text(_pages![_selectedPageIndex]['title'] as String),
      ),
      drawer: Maindrawer(),
      //essa lógica permite que o index seja alterado ao mudar o estado do valor pela função que está
      //posta no ontap
      body: _pages![_selectedPageIndex]['page'] as Widget,
      bottomNavigationBar: BottomNavigationBar(
        //precisa de uma função que receba um index para que consiga passar o index selecionado na lista de
        //widgets
        onTap: _selectPage,
        backgroundColor: Theme.of(context).primaryColor,
        selectedItemColor: Theme.of(context).highlightColor,
        unselectedIconTheme: IconThemeData(
          color: Theme.of(context).disabledColor,
        ),
        //permite que "marque" o item selecionado
        currentIndex: _selectedPageIndex,
        type: BottomNavigationBarType.shifting,
        items: [
          BottomNavigationBarItem(
            backgroundColor: Theme.of(context).primaryColor,
            icon: Icon(Icons.category),
            label: "Categorias",
          ),
          BottomNavigationBarItem(
            backgroundColor: Theme.of(context).primaryColor,
            icon: Icon(Icons.star),
            label: "Favoritos",
          ),
        ],
      ),
    );
  }
}
