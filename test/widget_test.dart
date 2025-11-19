import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// --- Definição de Dados ---
// Classe simples para representar uma tarefa.
class Task {
  final String title;
  Task(this.title);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista de Tarefas',
      // Remove a faixa de debug para uma aparência mais limpa
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Tema principal com a cor roxa escura
        primarySwatch: Colors.deepPurple,
        appBarTheme: const AppBarTheme(
          // Cor do AppBar para corresponder à imagem
          backgroundColor: Color(0xFF5C3E96), 
          foregroundColor: Colors.white,
          elevation: 0, // Remove a sombra
        ),
        // Cor de fundo levemente roxa
        scaffoldBackgroundColor: const Color(0xFFF0EFFF), 
        useMaterial3: true,
      ),
      home: const TodoHomePage(),
    );
  }
}

class TodoHomePage extends StatefulWidget {
  const TodoHomePage({super.key});

  @override
  State<TodoHomePage> createState() => _TodoHomePageState();
}

class _TodoHomePageState extends State<TodoHomePage> {
  // Lista de tarefas mockadas para exibir a interface
  final List<Task> _tasks = [
    Task("Estudar para a prova"),
    Task("Fazer a feira"),
    Task("Pagar as contas"),
    Task("Ligar para o médico"),
  ];

  // Controlador para o campo de texto da nova tarefa
  final TextEditingController _taskController = TextEditingController();

  // --- Funções Mockadas para Interação (Lógica será feita na aula) ---

  // Simula a adição de uma nova tarefa
  void _addTask() {
    if (_taskController.text.isNotEmpty) {
      setState(() {
        _tasks.add(Task(_taskController.text));
        _taskController.clear();
      });
    }
  }

  // Simula a remoção de uma tarefa
  void _removeTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
  }

  // Simula a limpeza de todas as tarefas
  void _clearAllTasks() {
    // Implementação mockada: limpa e fecha o menu.
    setState(() {
      _tasks.clear();
    });
    // Fecha o PopupMenu se estiver aberto
    Navigator.of(context).pop(); 
  }

  // Simula a exibição da tela "Sobre"
  void _showAbout() {
    // Fecha o PopupMenu
    Navigator.of(context).pop(); 
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Sobre"),
          content: const Text("App Lista de Tarefas (TODO) - Interface Flutter, desenvolvido em Português."),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("FECHAR"),
            ),
          ],
        );
      },
    );
  }
  
  // --- Widgets da Interface ---

  // Constrói o botão de menu de opções (PopupMenuButton)
  Widget _buildPopupMenu() {
    return PopupMenuButton<String>(
      onSelected: (String result) {
        // Lógica de seleção
        if (result == 'clear_all') {
          _clearAllTasks();
        } else if (result == 'about') {
          _showAbout();
        }
      },
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        PopupMenuItem<String>(
          value: 'clear_all',
          child: Row(
            children: const [
              Icon(Icons.close, color: Colors.black54),
              SizedBox(width: 8.0),
              Text('Limpar Todas'),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'about',
          child: Row(
            children: const [
              Icon(Icons.info_outline, color: Colors.black54),
              SizedBox(width: 8.0),
              Text('Sobre'),
            ],
          ),
        ),
      ],
      icon: const Icon(Icons.more_vert),
    );
  }

  // Constrói o card de entrada de nova tarefa
  Widget _buildNewTaskCard(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      elevation: 3.0,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text(
              "Nova Tarefa",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.w600,
                color: Color(0xFF5C3E96),
              ),
            ),
            const SizedBox(height: 15.0),
            // Campo de texto
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10.0),
                color: Colors.white,
              ),
              child: TextField(
                controller: _taskController,
                decoration: const InputDecoration(
                  hintText: "Digite sua tarefa...",
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 12.0),
                ),
                // Adiciona a tarefa ao pressionar 'Enter' no teclado
                onSubmitted: (_) => _addTask(),
              ),
            ),
            const SizedBox(height: 20.0),
            // Botão "Adicionar Tarefa"
            ElevatedButton(
              onPressed: _addTask,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE5DFFF), // Roxo claro do botão
                foregroundColor: const Color(0xFF5C3E96), // Roxo escuro do texto
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12.0),
              ),
              child: const Text(
                "Adicionar Tarefa",
                style: TextStyle(fontSize: 16.0),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lista de Tarefas"),
        actions: [
          _buildPopupMenu(),
        ],
      ),
      // Usa SingleChildScrollView para garantir que o conteúdo seja rolável se houver muitas tarefas
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Card de Nova Tarefa
              _buildNewTaskCard(context),

              const SizedBox(height: 24.0),

              // Rótulo "Suas Tarefas:"
              const Text(
                "Suas Tarefas:",
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5C3E96),
                ),
              ),

              const SizedBox(height: 12.0),

              // Lista de Tarefas (Gerada dinamicamente com base em _tasks)
              Column(
                children: _tasks.asMap().entries.map((entry) {
                  int index = entry.key;
                  Task task = entry.value;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: TaskItem(
                      task: task,
                      onDelete: () => _removeTask(index),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget Customizado para a exibição de cada item da tarefa
class TaskItem extends StatelessWidget {
  final Task task;
  final VoidCallback onDelete;

  const TaskItem({
    required this.task,
    required this.onDelete,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      elevation: 1.0,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
        child: Row(
          children: <Widget>[
            // Ícone da tarefa (Documento)
            const Icon(
              Icons.description,
              color: Colors.blueAccent,
              size: 24.0,
            ),
            const SizedBox(width: 15.0),
            // Título da Tarefa - Usa Expanded para ocupar o espaço restante
            // Este é o widget 'Expanded' solicitado.
            Expanded(
              child: Text(
                task.title,
                style: const TextStyle(fontSize: 16.0),
                overflow: TextOverflow.ellipsis, // Evita estouro de linha
              ),
            ),
            // Ícone de Excluir
            IconButton(
              icon: const Icon(
                Icons.delete_forever,
                color: Colors.red,
                size: 24.0,
              ),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}