import 'package:apprefeicoestelas/utils/appRoutes.dart';
import 'package:flutter/material.dart';
import 'package:apprefeicoestelas/models/meal.dart';

class Mealitem extends StatelessWidget {
  final Meal? meal;

  const Mealitem({this.meal});

  @override
  Widget build(BuildContext context) {
    _selectMeal() {
      //o then faz depois que a tela sair (é um future)
      Navigator.of(
        context,
      ).pushNamed(Approutes.INNERMEAL, arguments: meal).then((result) {
        if (result == null) {
          print("Sem result");
        } else {
          print(result);
        }
      });
    }

    return InkWell(
      onTap: _selectMeal,
      borderRadius: BorderRadius.circular(15),
      child: Card(
        color: Theme.of(context).cardColor,
        elevation: 2,
        margin: const EdgeInsets.all(10),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(15),
        ),
        child: Column(
          children: <Widget>[
            //para colocar widgets em cima uns dos outros
            Stack(
              children: <Widget>[
                //para alterar borders
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.vertical(
                    top: Radius.circular(15),
                  ),
                  child: Image.network(
                    meal!.imageUrl.toString(),
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                //definir onde o widget filho será posicionado
                Positioned(
                  bottom: 20,
                  right: 10,
                  child: Container(
                    width: 300,
                    color: Colors.black54,
                    padding: EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                    child: Text(
                      meal!.title.toString(),
                      style: TextStyle(fontSize: 26, color: Colors.white),
                      //pra fazer com que o texto tenha quebra de linha
                      softWrap: true,
                      //como lidar caso o texto seja muito grande e passe o tamanho
                      overflow: TextOverflow.fade,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsetsGeometry.all(20),
              child: Row(
                //deixa centralizadinho
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Icon(Icons.schedule, color: Theme.of(context).hintColor),
                      SizedBox(width: 6),
                      Text(
                        '${meal!.duration.toString()} min',
                        style: TextStyle(color: Theme.of(context).hintColor),
                      ),
                    ],
                  ),
                  Row(
                    children: <Widget>[
                      Icon(
                        Icons.attach_money,
                        color: Theme.of(context).hintColor,
                      ),
                      SizedBox(width: 1),
                      Text(
                        meal!.costTxt,
                        style: TextStyle(color: Theme.of(context).hintColor),
                      ),
                    ],
                  ),
                  Row(
                    children: <Widget>[
                      Icon(Icons.work, color: Theme.of(context).hintColor),
                      SizedBox(width: 6),
                      Text(
                        meal!.complexityTxt,
                        style: TextStyle(color: Theme.of(context).hintColor),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
