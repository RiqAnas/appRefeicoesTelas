import 'package:apprefeicoestelas/components/mainDrawer.dart';
import 'package:apprefeicoestelas/models/settings.dart';
import 'package:flutter/material.dart';

class Settingspage extends StatefulWidget {
  final Function onChangedSwitch;
  final Settings settings;

  Settingspage(this.onChangedSwitch, this.settings);
  @override
  State<Settingspage> createState() => _SettingspageState();
}

class _SettingspageState extends State<Settingspage> {
  Settings? settings;

  @override
  void initState() {
    super.initState();
    settings = widget.settings;
  }

  Widget _createSwitch(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return SwitchListTile.adaptive(
      title: Text(title),
      value: value,
      onChanged: (value) {
        onChanged(value);
        widget.onChangedSwitch(settings);
      },
      subtitle: Text(subtitle),
      activeThumbColor: Colors.red,
    );
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Theme.of(context).canvasColor,
      appBar: AppBar(
        title: Text("Configurações"),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      drawer: Maindrawer(),
      body: Column(
        children: <Widget>[
          Container(
            padding: EdgeInsets.all(20),
            child: Text(
              "Configurações",
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Expanded(
            child: ListView(
              children: <Widget>[
                _createSwitch(
                  "Sem Glúten",
                  "Exibe apenas refeições sem glúten",
                  settings!.isGlutenFree,
                  (value) => setState(() => settings!.isGlutenFree = value),
                ),
                _createSwitch(
                  "Sem Lactose",
                  "Exibe apenas refeições sem lactose",
                  settings!.isLactoseFree,
                  (value) => setState(() => settings!.isLactoseFree = value),
                ),
                _createSwitch(
                  "Vegetariana",
                  "Exibe apenas refeições vegetarianas",
                  settings!.isVegetarian,
                  (value) => setState(() => settings!.isVegetarian = value),
                ),
                _createSwitch(
                  "Vegana",
                  "Exibe apenas refeições veganas",
                  settings!.isVegan,
                  (value) => setState(() => settings!.isVegan = value),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
