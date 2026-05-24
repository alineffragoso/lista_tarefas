import 'package:flutter/material.dart';
import 'db_helper.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Minhas Tarefas',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const TarefasPage(),
    );
  }
}

class TarefasPage extends StatefulWidget {
  const TarefasPage({super.key});

  @override
  State<TarefasPage> createState() => _TarefasPageState();
}

class _TarefasPageState extends State<TarefasPage> {
  final DBHelper _dbHelper = DBHelper();
  final TextEditingController _controller = TextEditingController();
  List<Map<String, dynamic>> _tarefas = [];

  @override
  void initState() {
    super.initState();
    _atualizarLista();
  }

  // LEITURA DO BANCO DE DADOS
  void _atualizarLista() async {
    final dados = await _dbHelper.buscarTarefas();
    setState(() {
      _tarefas = dados;
    });
  }

  // INSERÇÃO NO BANCO DE DADOS
  void _salvarTarefa() async {
    if (_controller.text.isEmpty) return;

    await _dbHelper.inserirTarefa(_controller.text);
    _controller.clear();
    _atualizarLista(); // Atualiza a tela com o dado novo
    Navigator.of(context).pop(); // Fecha a caixinha de digitação
  }

  void _abrirFormulario() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nova Tarefa'),
        content: TextField(
          controller: _controller,
          decoration: const InputDecoration(hintText: 'Digite a tarefa aqui...'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: _salvarTarefa,
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Tarefas'),
        backgroundColor: Colors.blue,
      ),
      body: _tarefas.isEmpty
          ? const Center(child: Text('Nenhuma tarefa cadastrada.'))
          : ListView.builder(
              itemCount: _tarefas.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: const Icon(Icons.assignment_turned_in, color: Colors.blue),
                    title: Text(_tarefas[index]['titulo']),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirFormulario,
        child: const Icon(Icons.add),
      ),
    );
  }
}