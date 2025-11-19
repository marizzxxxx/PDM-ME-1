import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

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
      // debug
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        
        primarySwatch: Colors.indigo,
        appBarTheme: const AppBarTheme(
       
          backgroundColor: Color.fromARGB(255, 62, 107, 150), 
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        
        scaffoldBackgroundColor: const Color.fromARGB(255, 239, 244, 255), 
        useMaterial3: true,
      ),
      home: const TodoHomePage(),
    );
  }
}

class TodoHomePage extends StatefulWidget {
  const TodoHomePage({super.key});

  // estado
  @override
  State<TodoHomePage> createState() => _TodoHomePageState();
}

class _TodoHomePageState extends State<TodoHomePage> {
  
  // Lista inicial
  final List<Task> _tasks = [
    Task("Fazer o TCC para poder se formar!!"),
  ];

  // Controler
  final TextEditingController _taskController = TextEditingController();

 

  // Adc task
  void _addTask() {
    if (_taskController.text.isNotEmpty) {
      
      setState(() {
        _tasks.add(Task(_taskController.text));
        _taskController.clear(); 
      });
    }
  }

  // Remv task
  void _removeTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
  }

  // clean all tasks
  void _clearAllTasks() {
    setState(() {
      _tasks.clear();
    });
    
    Navigator.of(context).pop(); 
  }

  // about app
  void _showAbout() {
    
    Navigator.of(context).pop(); 
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Sobre"),
          content: const Text("App Lista de Tarefas (TODO) - Interface Flutter."),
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
  


  // 3 pontos
  Widget _buildPopupMenu() {
    return PopupMenuButton<String>(
      onSelected: (String result) {
        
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
      icon: const Icon(Icons.more_vert), // icon ponto
    );
  }

  // Card task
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
                color: Color.fromARGB(255, 62, 115, 150),
              ),
            ),
            const SizedBox(height: 15.0),
            // Caixa type task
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
                
                onSubmitted: (_) => _addTask(),
              ),
            ),
            const SizedBox(height: 20.0),
            // but adc task
            ElevatedButton(
              onPressed: _addTask,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 223, 241, 255), // O roxo clarinho do botão.
                foregroundColor: const Color.fromARGB(255, 62, 77, 150), // O roxo escuro do texto.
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

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              
              _buildNewTaskCard(context),

              const SizedBox(height: 24.0),

              
              const Text(
                "Suas Tarefas:",
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 62, 78, 150),
                ),
              ),

              const SizedBox(height: 12.0),

              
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


class TaskItem extends StatelessWidget {
  final Task task;
  final VoidCallback onDelete; //lixoooo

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
            // Ícon dooc
            const Icon(
              Icons.description,
              color: Colors.blueAccent,
              size: 24.0,
            ),
            const SizedBox(width: 15.0),
            
            Expanded(
              child: Text(
                task.title,
                style: const TextStyle(fontSize: 16.0),
                overflow: TextOverflow.ellipsis, 
              ),
            ),
            //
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