import 'package:atividade_flutter/screen/HomePage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPage();
}

class _LoginPage extends State<LoginPage> {
  final TextEditingController _EmailController = TextEditingController();
  final TextEditingController _PasswordController = TextEditingController();

  bool Logou = false;

  void _logar() {
    setState(() {
      var email = _EmailController.text;
      var password = _PasswordController.text;

      if(email == "admin" && password == "123"){
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Email ou senha incorretos!"),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 3),
          ),
        );
      }

    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 500,
              child: TextField(
                controller: _EmailController,
                decoration: InputDecoration(
                  labelText: "Email:",
                  contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                ),
              ),
            ),

            SizedBox(height: 20),

            SizedBox(
              width: 500,
              child: TextField(
                controller: _PasswordController,
                decoration: InputDecoration(
                  labelText: "Senha:",
                  contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                ),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    textStyle: const TextStyle(
                        fontSize: 20,
                        color: Colors.white
                    ),
                    backgroundColor: Colors.black
                ),
                onPressed: (){
                  _logar();
                },
                child: Text("Login", selectionColor: Colors.white,)
            ),
          ],
        ),
      ),
    );
  }
}
