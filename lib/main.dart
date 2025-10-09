import 'package:apprefeicoestelas/pages/categoryPage.dart';
import 'package:apprefeicoestelas/pages/innermealspage.dart';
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
        primaryColor: Colors.tealAccent,
        textTheme: GoogleFonts.alexandriaTextTheme(),
      ),
      initialRoute: '/',
      //um map
      routes: {
        Approutes.MEALS: (ctx) => Mealspage(),
        Approutes.HOME: (ctx) => Categorypage(),
        Approutes.INNERMEAL: (ctx) => Innermealspage(),
      },
      onUnknownRoute: (settings) {
        return MaterialPageRoute(builder: (_) => Categorypage());
      },
    );
  }
}
