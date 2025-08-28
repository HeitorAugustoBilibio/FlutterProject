import 'dart:math';

import 'package:atividade_flutter/component/MenuComponent.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SorteioPage extends StatefulWidget {
  const SorteioPage({super.key});
  @override
  State<SorteioPage> createState() => _SorteioPage();
}

class _SorteioPage extends State<SorteioPage>{
  int numero = 0;

  void _sortear(){
    setState(() {
      numero = Random().nextInt(100);

      if(numero == 50){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Você Ganhouuu!"),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
          ),
        );
      }
    });  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text("Drawer"),
        ),
        drawer: MenuComponent(),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              numero.toString(),
              style: TextStyle(
                fontSize: 64,
              ),
            ),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    textStyle: const TextStyle(
                        fontSize: 20,
                        color: Colors.black
                    ),
                    backgroundColor: Colors.white
                ),
                onPressed: (){
                  _sortear();
                },
                child: Text("Sortear")
            ),
          ],
        ),
      )
    );
  }
}