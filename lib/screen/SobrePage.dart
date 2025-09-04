import 'package:atividade_flutter/component/MenuComponent.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SobrePage extends StatefulWidget {
  const SobrePage({super.key});
  @override
  State<SobrePage> createState() => _SobrePage();
}

class _SobrePage extends State<SobrePage>{
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(),
      drawer: MenuComponent(),
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/logo.png',
              width: 300,
              height: 300,
              fit: BoxFit.contain,
            ),

            SizedBox(height: 16),

            Text(
                "Objetivo da Atividade",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("● Praticar formulários e validações."),
                Text("● Reforçar o uso de navegação entre telas."),
                Text("● Aprender a criar componentes reutilizáveis (menu)."),
                Text("● Usar SnackBar/Dialog para feedback ao usuário."),
                Text("● Consolidar conceitos de layout, imagens e lógica condicional."),
                Text("● Avaliação de Aprendizado."),
              ],
            ),

            SizedBox(height: 20),

            Text(
              "Heitor Augusto Bilibio",
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}