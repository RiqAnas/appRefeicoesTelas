import 'package:apprefeicoestelas/data/meals_dummy_data.dart';
import 'package:apprefeicoestelas/models/meal.dart';
import 'package:apprefeicoestelas/models/settings.dart';
import 'package:apprefeicoestelas/pages/innermealspage.dart';
import 'package:apprefeicoestelas/pages/settingsPage.dart';
import 'package:apprefeicoestelas/pages/tabspage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/mealsPage.dart';
import 'utils/appRoutes.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Settings _settings = Settings();
  List<Meal> _availableMeal = DUMMY_MEALS;
  List<Meal> _favoritesMeals = [];
  void _filterMeals(Settings settings) {
    setState(() {
      this._settings = settings;
      _availableMeal = DUMMY_MEALS.where((meal) {
        final filterGluten = settings.isGlutenFree && !meal.isGlutenFree!;
        final filterLactose = settings.isLactoseFree && !meal.isLactoseFree!;
        final filterVegetarian = settings.isVegetarian && !meal.isVegetarian!;
        final filterVegan = settings.isVegan && !meal.isVegan!;
        return !filterGluten &&
            !filterLactose &&
            !filterVegetarian &&
            !filterVegan;
      }).toList();
    });
  }

  void _toggleFavorite(Meal meal) {
    setState(() {
      _favoritesMeals.contains(meal)
          ? _favoritesMeals.remove(meal)
          : _favoritesMeals.add(meal);
    });
  }

  bool _isFavorite(Meal meal) {
    return _favoritesMeals.contains(meal) ? true : false;
  }

  ThemeData _darkTheme() {
    return ThemeData(
      secondaryHeaderColor: Colors.blue,
      highlightColor: const Color.fromARGB(197, 255, 255, 193),
      disabledColor: const Color.fromARGB(45, 24, 16, 92),
      canvasColor: const Color.fromARGB(248, 33, 31, 36),
      primaryColor: Colors.blueAccent,
      hintColor: Colors.white,
      hoverColor: Color.fromARGB(255, 180, 180, 180),
      cardColor: Colors.black,
      textTheme: GoogleFonts.alexandriaTextTheme(),
      dividerColor: const Color.fromARGB(255, 181, 255, 248),
      focusColor: Colors.teal,
    );
  }

  ThemeData _lightTheme() {
    return ThemeData(
      secondaryHeaderColor: Colors.red,
      highlightColor: const Color.fromARGB(255, 255, 197, 193),
      disabledColor: const Color.fromARGB(255, 146, 47, 47),
      canvasColor: const Color.fromARGB(255, 255, 248, 220),
      primaryColor: Colors.redAccent,
      hintColor: Colors.black,
      hoverColor: Color.fromARGB(255, 85, 85, 85),
      cardColor: Colors.white,
      textTheme: GoogleFonts.alexandriaTextTheme(),
      dividerColor: Color.fromARGB(255, 255, 247, 175),
      focusColor: Colors.yellow,
    );
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      title: "COZINHE",
      theme: this._settings.isdarkMode ? _darkTheme() : _lightTheme(),
      initialRoute: '/',
      //um map
      routes: {
        Approutes.MEALS: (ctx) => Mealspage(_availableMeal),
        Approutes.HOME: (ctx) => Tabspage(_favoritesMeals),
        Approutes.INNERMEAL: (ctx) =>
            Innermealspage(_toggleFavorite, _isFavorite),
        Approutes.SETTINGS: (ctx) => Settingspage(_filterMeals, _settings),
      },
      onUnknownRoute: (settings) {
        return MaterialPageRoute(builder: (_) => Tabspage(_favoritesMeals));
      },
    );
  }
}
