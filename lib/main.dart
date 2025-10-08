import 'package:apprefeicoestelas/pages/categoryPage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      title: "COZINHE",
      theme: ThemeData(primaryColor: Colors.tealAccent),
      home: Categorypage(),
    );
  }
}
