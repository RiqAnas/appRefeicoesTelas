import 'package:apprefeicoestelas/utils/appRoutes.dart';
import 'package:flutter/material.dart';

class Maindrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Widget _createItem(IconData icon, String label, Function() fn) {
      return ListTile(
        leading: Icon(icon, size: 26, color: Theme.of(context).hintColor),
        title: Text(
          label,
          style: TextStyle(color: Theme.of(context).hintColor),
        ),
        onTap: fn,
      );
    }

    // TODO: implement build
    return Drawer(
      backgroundColor: Theme.of(context).canvasColor,
      child: Column(
        children: <Widget>[
          Container(
            height: 120,
            width: double.infinity,
            padding: EdgeInsets.all(20),
            color: Theme.of(context).secondaryHeaderColor,
            alignment: Alignment.bottomRight,
            child: Text(
              'Vamos Cozinhar!',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 29),
              softWrap: true,
            ),
          ),
          _createItem(
            Icons.restaurant,
            "Refeições",
            () => Navigator.of(context).pushReplacementNamed(Approutes.HOME),
          ),
          _createItem(
            Icons.settings,
            "Configurações",
            () =>
                Navigator.of(context).pushReplacementNamed(Approutes.SETTINGS),
          ),
        ],
      ),
    );
  }
}
