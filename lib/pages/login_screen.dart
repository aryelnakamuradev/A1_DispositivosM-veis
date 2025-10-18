import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/api_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final service = ApiService();
  bool isLoading = false;
  void login(String username, String password, BuildContext context) async {
    setState(() {
      isLoading = true;
    });
    final success = await service.login(username: username, password: password);

    setState(() {
      isLoading = false;
    });

    if (success) {
      print("Sucesso");
      Navigator.of(context).pushNamed("/home");
    }
    else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Nao deu certo")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final TextEditingController userController = TextEditingController();
    
    final TextEditingController passwordController = TextEditingController();

    return Scaffold(appBar: AppBar(title: Text("Login", style: TextStyle(color: Colors.white),), backgroundColor: Colors.blue,),
    body: Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 420), 
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Form(child: 
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: userController,
                decoration: InputDecoration(hintText: "Usuario"),
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: passwordController,
                decoration: InputDecoration(hintText: "Senha"),
                obscureText: true,
              ),
              SizedBox(height: 12),
              FilledButton(
                onPressed: (){
                  login(userController.text, passwordController.text, context);
                }, 
                child: isLoading ? SizedBox(width: 20 ,height: 20,child: CircularProgressIndicator(color: Colors.white ,)): Text("Entrar")
                ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                Text("Não tem conta? "),
                InkWell(
                  onTap: () {
                  Navigator.of(context).pushNamed("/register");
                  },
                  child: Text("Cadastre-se "),
                )
              ],)
            ],
          )),
        ),),
    ),
    );
  }
}
