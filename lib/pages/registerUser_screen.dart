import 'package:flutter/material.dart';

class RegisterUserScreen extends StatefulWidget {
  const RegisterUserScreen({super.key});

  @override
  State<RegisterUserScreen> createState() => _RegisterUserScreenState();
}

class _RegisterUserScreenState extends State<RegisterUserScreen> {
  @override
  Widget build(BuildContext context) {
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
                decoration: InputDecoration(hintText: "Usuario"),
              ),
              SizedBox(height: 12),
              TextFormField(
                decoration: InputDecoration(hintText: "Email"),
              ),
              SizedBox(height: 12),
              TextFormField(
                decoration: InputDecoration(hintText: "Senha"),
                obscureText: true,
              ),
              SizedBox(height: 12),
              TextFormField(
                decoration: InputDecoration(hintText: "Confirmar Senha"),
                obscureText: true,
              ),
              SizedBox(height: 12),
              FilledButton(onPressed: (){}, child: Text("Entrar")),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                Text("Já tem uma conta? "),
                InkWell(
                  onTap: () {
                  Navigator.of(context).pop();
                  },
                  child: Text("Login "),
                )
              ],)
            ],
          )),
        ),),
    ),
    );
  }
}
