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

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      title: "COZINHE",
      theme: ThemeData(
        secondaryHeaderColor: Colors.red,
        highlightColor: const Color.fromARGB(255, 255, 197, 193),
        disabledColor: const Color.fromARGB(255, 146, 47, 47),
        canvasColor: const Color.fromARGB(255, 255, 248, 220),
        primaryColor: Colors.redAccent,
        textTheme: GoogleFonts.alexandriaTextTheme(),
      ),
      initialRoute: '/',
      //um map
      routes: {
        Approutes.MEALS: (ctx) => Mealspage(),
        Approutes.HOME: (ctx) => Tabspage(),
        Approutes.INNERMEAL: (ctx) => Innermealspage(),
        Approutes.SETTINGS: (ctx) => Settingspage(),
      },
      onUnknownRoute: (settings) {
        return MaterialPageRoute(builder: (_) => Tabspage());
      },
    );
  }
}
