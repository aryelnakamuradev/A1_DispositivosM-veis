import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  late final http.Client _client;

  ApiService({http.Client? client}) {
    _client = client ?? http.Client();
  }

  Future<bool> login({
    required String username,
    required String password,
  }) async {
    final response = await _client.post(
      Uri.parse("https://dummyjson.com/auth/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"username": username, "password": password}),
    );

    if (response.statusCode >= 200 && response.statusCode <= 300) {
      return true;
    }
    return false;
  }

  Future<List<Person>> obterPeople() async {
    final response = await _client.get(
      Uri.parse("https://68f1777eb36f9750dee961b9.mockapi.io/usuarios"),
      headers: {"Content-Type": "application/json"},
    );
    final data = jsonDecode(response.body);
    if (data is! List) {
      throw Exception();
    }
    final people = data.map((E) => Person.fromJson(E)).toList();
    return people;
  }

  Future<bool> cadastrarPessoa({
    required String username,
    required String mail,
    required String cpf,
  }) async {
    final response = await _client.post(
      Uri.parse("https://68f1777eb36f9750dee961b9.mockapi.io/usuarios"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"nome": username, "email": mail, "cpf": cpf }),
    );

    if (response.statusCode >= 200 && response.statusCode <= 300) {
      return true;
    }
    return false;
  }

  Future<bool> editarPessoa({
    required String id,
    required String username,
    required String mail,
    required String cpf,
  }) async {
    final response = await _client.put(
      Uri.parse("https://68f1777eb36f9750dee961b9.mockapi.io/usuarios/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"nome": username, "email": mail, "cpf": cpf }),
    );

    if (response.statusCode >= 200 && response.statusCode <= 300) {
      return true;
    }
    return false;
  }

  Future<bool> excluirPessoa({
    required String id
  }) async {
    final response = await _client.delete(
      Uri.parse("https://68f1777eb36f9750dee961b9.mockapi.io/usuarios/$id"),
      headers: {"Content-Type": "application/json"},
    );

    if (response.statusCode >= 200 && response.statusCode <= 300) {
      return true;
    }
    return false;
  }
}

class Person {
  final String name;
  final String cpf;
  final String celular;
  final String id;
  final String email;

  Person(this.name, this.cpf, this.email, this.id, this.celular);

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      json["nome"],
      json["cpf"],
      json["email"],
      json["id"],
      json["celular"],
    );
  }
}
