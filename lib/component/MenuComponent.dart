import 'package:atividade_flutter/screen/CalculadoraPage.dart';
import 'package:atividade_flutter/screen/HomePage.dart';
import 'package:atividade_flutter/screen/SobrePage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MenuComponent extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return
      Drawer(
        child: ListView(
          children: [
            DrawerHeader(child:
            Text("Meu Usuario",
              style: TextStyle(color: Colors.pink, fontSize: 20),)
            ),
            ListTile(
              title: Text("Home"),
              onTap: (){
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) =>
                        HomePage()));
              },
            ),
            ListTile(
              title: Text("Calculadora"),
              onTap: (){
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) =>
                        CalculadoraPage()));
              },
            ),
            ListTile(
              title: Text("Sobre"),
              onTap: (){
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) =>
                        SobrePage()));
              },
            ),
          ],
        ),
      );
  }
}

