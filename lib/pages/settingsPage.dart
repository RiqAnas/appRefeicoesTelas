import 'package:apprefeicoestelas/components/mainDrawer.dart';
import 'package:flutter/material.dart';

class Settingspage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Theme.of(context).canvasColor,
      appBar: AppBar(title: Text("Configurações")),
      drawer: Maindrawer(),
      body: Center(child: Text("Configurações")),
    );
  }
}
