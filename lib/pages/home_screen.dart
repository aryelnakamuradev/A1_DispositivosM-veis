import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final service = ApiService();
  late Future<List<Person>> _future;

  @override
  void initState() {
    super.initState();
    _future = service.obterPeople();
  }

  void reload() {
    setState(() {
      _future = service.obterPeople();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cadastro de Pessoas",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
      ),
      body: FutureBuilder(
        future: _future,
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (asyncSnapshot.hasError) {
            return Center(child: Text("Deu erro"));
          }
          final people = asyncSnapshot.data!;
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.separated(
              itemBuilder: (_, i) => PersonCard(person: people[i], onSave: () { reload(); },),
              separatorBuilder: (_, __) => SizedBox(height: 12),
              itemCount: people.length,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.of(context).pushNamed("/registerperson");
          reload();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

class PersonCard extends StatelessWidget {
  final Person person;
  final VoidCallback onSave;
  const PersonCard({super.key, required this.person, required this.onSave});
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1.5,
      child: ListTile(
        onTap: () async {
          await Navigator.of(context).pushNamed("/registerperson", arguments: person);
          onSave();
        } ,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: CircleAvatar(radius: 24, child: Icon(Icons.person, size: 28)),
        title: Text("Nome: ${person.name}"),
        subtitle: Padding(
          padding: EdgeInsets.only(top: 6),
          child: Column(
            children: [
              Text("CPF: ${person.cpf}"),
              Text("Phone: ${person.celular}"),
            ],
            crossAxisAlignment: CrossAxisAlignment.start,
          ),
        ),
      ),
    );
  }
}
