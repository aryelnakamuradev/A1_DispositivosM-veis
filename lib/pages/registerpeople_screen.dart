import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/api_service.dart';

class RegisterPeopleScreen extends StatefulWidget {
  const RegisterPeopleScreen({super.key});

  @override
  State<RegisterPeopleScreen> createState() => _RegisterPeopleScreenState();
}

class _RegisterPeopleScreenState extends State<RegisterPeopleScreen> {
  final service = ApiService();
  late Person? person = null;
  bool isLoading = false;
  bool isExcluirLoading = false;
  void registrarPessoa(
    String nome,
    String cpf,
    String email,
    BuildContext context,
  ) async {
    setState(() {
      isLoading = true;
    });
    final success = await service.cadastrarPessoa(
      username: nome,
      mail: email,
      cpf: cpf,
    );
    setState(() {
      isLoading = false;
    });

    if (success) {
      print("Sucesso");
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Nao deu certo")));
    }
  }

  void excluirPessoa(
    String id,
    BuildContext context
  ) async {
    setState(() {
      isExcluirLoading = true;
    });
    final success = await service.excluirPessoa(
     id: id
    );
    setState(() {
      isExcluirLoading = false;
    });

    if (success) {
      print("Sucesso");
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Nao deu certo")));
    }
  }

  void editarPessoa(
    String id,
    String nome,
    String cpf,
    String email,
    BuildContext context,
  ) async {
    setState(() {
      isLoading = true;
    });
    final success = await service.editarPessoa(
      id: id,
      username: nome,
      mail: email,
      cpf: cpf,
    );
    setState(() {
      isLoading = false;
    });

    if (success) {
      print("Sucesso");
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Nao deu certo")));
    }
  }

  @override
  Widget build(BuildContext context) {
    person = ModalRoute.of(context)?.settings.arguments as Person?;
    final TextEditingController nomeController = TextEditingController(
      text: person?.name,
    );
    final TextEditingController emailController = TextEditingController(
      text: person?.email,
    );
    final TextEditingController cpfController = TextEditingController(
      text: person?.cpf,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text("Cadastro", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    decoration: InputDecoration(hintText: "Nome"),
                    controller: nomeController,
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    decoration: InputDecoration(hintText: "Email"),
                    controller: emailController,
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    decoration: InputDecoration(hintText: "CPF"),
                    controller: cpfController,
                  ),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: FilledButton(
                          onPressed: () {
                            if (person != null) {
                              editarPessoa(
                                person!.id,
                                nomeController.text,
                                cpfController.text,
                                emailController.text,
                                context,
                              );
                            } else {
                              registrarPessoa(
                                nomeController.text,
                                cpfController.text,
                                emailController.text,
                                context,
                              );
                            }
                          },
                          child: isLoading
                              ? CircularProgressIndicator(color: Colors.white,)
                              : Text("Salvar"),
                        ),
                      ),
                      if (person != null) ...[
                        SizedBox(width: 12),
                        Expanded(
                          child: FilledButton(
                            onPressed: () {
                            excluirPessoa(person!.id, context);
                            },
                            child: isExcluirLoading
                              ? CircularProgressIndicator(color: Colors.white,)
                              : Text("Excluir"),                       
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
