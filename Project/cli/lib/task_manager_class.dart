import "dart:convert";
import "dart:io";
import "dart:math";

class Taskmanager {
  List<Task> tasks = [];

  Taskmanager();

  Future<void> loadTasks() async {
    final file = File("tasks.json");

    if (!await file.exists()) {
      tasks = [];
      return;
    }
    final jsonString = await file.readAsString();

    if (jsonString.trim().isEmpty) {
      tasks = [];
      return;
    }

    final List<dynamic> jsonList = jsonDecode(jsonString);
    // ohne Decode also jsonString = {"title":"gym","description":"chest-day","isCompleted":false}
    // mit Decode also jsonList = {title: gym, description: chest-day, isCompleted: false}

    tasks = jsonList.map((json) => Task.fromJson(json)).toList();
  }

  Future<void> saveTasks() async {
    final file = File("tasks.json");
    final jsonString = jsonEncode(tasks.map((t) => t.toJson()).toList());
    await file.writeAsString(jsonString);
  }

  Future<void> createTask({
    required String title,
    required String description,
  }) async {
    int nextId = tasks.map((t) => t.id).reduce(max) + 1;

    Task newTask = Task(
      id: nextId,
      title: title,
      description: description,
      isCompleted: false,
    );

    tasks.add(newTask);
    await saveTasks();
  }

  Future<void> deleteTask({required int id}) async {
    tasks.removeWhere((task) => task.id == id);
    await saveTasks();
  }

  Future<void> editTask({
    required int taskIdSelection,
    required String fieldSelection,
    required dynamic change,
  }) async {
    Task task = tasks.firstWhere(
      (task) => task.id == taskIdSelection,
      orElse: () => throw Exception("Task nicht gefunden"),
    );

    switch (fieldSelection) {
      case "1":
        task.title = change;
        break;

      case "2":
        task.description = change;
        break;

      case "3":
        task.isCompleted = change.toLowerCase() == "true";
        break;

      default:
        print("Ungültiges Feld");
        return;
    }

    await saveTasks();
  }
}

class Task {
  int id;
  String title;
  String description;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.description,
    this.isCompleted = false,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "isCompleted": isCompleted,
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      isCompleted: json['isCompleted'] ?? false,
    );
  }

  // Dies ist ein factory-Konstruktor, welcher nicht wie der Standart-Konstruktor direkt ein neues Objekt erstellt sondern Logic beinhalten darf und entscheiden kann was zurueckgegeben wird(kann auch nichts zurueckgeben).

  // Dieser factory-Konstruktor nimmt nun ein decodetes json also dann ein(Map<String, dynamic>) und mit return Task, erstellt es aus diesem ein nues Task Objekt, welches Dart nutzen kann
}
