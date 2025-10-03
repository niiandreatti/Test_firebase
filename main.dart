import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc.dart';
import 'note.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // 1. Declarar controladores para os campos de texto
  final TextEditingController _tarefaController = TextEditingController();
  final TextEditingController _urgenciaController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  // Opcional: Limpar controladores quando o widget for descartado
  @override
  void dispose() {
    _tarefaController.dispose();
    _urgenciaController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ManagerBloc(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: SingleChildScrollView(
          // Adiciona SingleChildScrollView para evitar overflow
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment:
                CrossAxisAlignment.stretch, // Estica os campos de texto
            children: <Widget>[
              // Campo 1: ID
              TextField(
                controller: _tarefaController,
                decoration: const InputDecoration(
                  labelText: 'Tarefa',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.text,
              ),
              const SizedBox(height: 16),

              // Campo 2: Título
              TextField(
                controller: _urgenciaController,
                decoration: const InputDecoration(
                  labelText: 'Urgencia',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // Campo 3: Descrição
              TextField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Descrição da Nota',
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
              ),
              const SizedBox(height: 32),

              // O botão para Salvar
              Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () {
                    if (_tarefaController.text.isNotEmpty &&
                        _urgenciaController.text.isNotEmpty &&
                        _descriptionController.text.isNotEmpty) {
                      try {
                        // Pega a instância do BLoC
                        ManagerBloc bloc =
                            BlocProvider.of<ManagerBloc>(context);

                        Note note = Note(
                          tarefa: _tarefaController.text,
                          urgencia: _urgenciaController.text,
                          description: _descriptionController.text,
                        );

                        bloc.add(SubmitEvent(note: note));

                        _tarefaController.clear();
                        _urgenciaController.clear();
                        _descriptionController.clear();

                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Nota enviada com sucesso!')));
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text('Erro ao encontrar o BLoC: $e')),
                        );
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Preencha todos os campos!')),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('SALVAR TAREFA',
                      style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
