import 'package:atividade_flutter/component/BuildButton.dart';
import 'package:atividade_flutter/component/MenuComponent.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CalculadoraPage extends StatefulWidget {
  const CalculadoraPage({super.key});
  @override
  State<CalculadoraPage> createState() => _CalculadoraPage();
}

class _CalculadoraPage extends State<CalculadoraPage>{
  double? _numero1;
  double? _numero2;
  String _display = '';
  String? _operador;

  void BotaoAperado(String Value){
    setState(() {
      if(Value == "+" || Value == "-" || Value == "*" || Value == "/"){
         _numero1 = double.tryParse(_display);
         _operador = Value;
         _display = '';
      }
      else if(Value == '=') {
        _numero2 = double.tryParse(_display);
        if (_numero1 != null && _numero2 != null && _operador != null) {
          switch (_operador) {
            case '+':
              _display = (_numero1! + _numero2!).toString();
              break;
            case '-':
              _display = (_numero1! - _numero2!).toString();
              break;
            case '*':
              _display = (_numero1! * _numero2!).toString();
              break;
            case '/':
              if(_numero1 == 0 || _numero2 == 0 ){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Numero não podem ser dividido por 0"),
                    backgroundColor: Colors.red,
                    duration: Duration(seconds: 3),
                  ),
                );
                _numero1 = null;
                _numero2 = null;
                _operador = '';
                _display = '';
                break;
              }
              _display = (_numero1! / _numero2!).toString();
              break;
          }
          _numero1 = null;
          _numero2 = null;
          _operador = '';
        }
      }
      else if(Value == 'CE'){
        _numero1 = 0;
        _numero2 = 0;
        _operador = '';
        _display = '';
      }
      else if(Value == 'X'){
        if (_display.isNotEmpty) {
          _display = _display.substring(0, _display.length - 1);
        }
      }
      else {
        _display += Value;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      drawer: MenuComponent(),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              color: Colors.black,
              alignment: Alignment.bottomRight,
              padding: EdgeInsets.all(24),
              child: Text(
                _display.isEmpty ? _display = '0' : _display,
                style: TextStyle(fontSize: 48, color: Colors.white),
              ),
            ),
          ),

          Expanded(
            flex: 5,
            child: GridView.count(
                crossAxisCount: 4,
                childAspectRatio: 1.5,
                mainAxisSpacing: 1,
                crossAxisSpacing: 1,
                children: [
                  Buildbutton(
                    label: 'CE',
                    onTap: () {
                      BotaoAperado("CE");
                    },
                  ),
                  Buildbutton(
                    label: '',
                    onTap: () {
                      BotaoAperado("");
                    },
                  ),
                  Buildbutton(
                    label: '',
                    onTap: () {
                      BotaoAperado("");
                    },
                  ),
                  Buildbutton(
                    label: 'X',
                    onTap: () {
                      BotaoAperado("X");
                    },
                  ),
                  Buildbutton(
                    label: '7',
                    onTap: () {
                      BotaoAperado("7");
                    },
                  ),
                  Buildbutton(
                    label: '8',
                    onTap: () {
                      BotaoAperado("8");
                    },
                  ),
                  Buildbutton(
                    label: '9',
                    onTap: () {
                      BotaoAperado("9");
                    },
                  ),
                  Buildbutton(
                    label: '/',
                    onTap: () {
                      BotaoAperado("/");
                    },
                  ),
                  Buildbutton(
                    label: '4',
                    onTap: () {
                      BotaoAperado("4");
                    },
                  ),
                  Buildbutton(
                    label: '5',
                    onTap: () {
                      BotaoAperado("5");
                    },
                  ),
                  Buildbutton(
                    label: '6',
                    onTap: () {
                      BotaoAperado("6");
                    },
                  ),
                  Buildbutton(
                    label: '*',
                    onTap: () {
                      BotaoAperado("*");
                    },
                  ),
                  Buildbutton(
                    label: '1',
                    onTap: () {
                      BotaoAperado("1");
                    },
                  ),
                  Buildbutton(
                    label: '2',
                    onTap: () {
                      BotaoAperado("2");
                    },
                  ),
                  Buildbutton(
                    label: '3',
                    onTap: () {
                      BotaoAperado("3");
                    },
                  ),
                  Buildbutton(
                    label: '-',
                    onTap: () {
                      BotaoAperado("-");
                    },
                  ),
                  Buildbutton(
                    label: '.',
                    onTap: () {
                      BotaoAperado(".");
                    },
                  ),
                  Buildbutton(
                    label: '0',
                    onTap: () {
                      BotaoAperado("0");
                    },
                  ),
                  Buildbutton(
                    label: '=',
                    onTap: () {
                      BotaoAperado("=");
                    },
                  ),
                  Buildbutton(
                    label: '+',
                    onTap: () {
                      BotaoAperado("+");
                    },
                  ),
                ]
            )
          )
        ],
      ),
    );
  }
}
