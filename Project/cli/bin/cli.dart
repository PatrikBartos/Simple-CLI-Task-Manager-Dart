import "package:cli/functions.dart";
import "package:cli/task_manager_class.dart";

Future<void> main() async {
  Taskmanager taskManager = Taskmanager();
  await taskManager.loadTasks();

  bool isRunning = true;

  while (isRunning) {
    var input = showMenu();

    if (input == "1") {
      try {
        var (title, description) = createTaskUserInput();

        await taskManager.createTask(title: title, description: description);
        continue;
      } catch (e) {
        print(e);
      }
    } else if (input == "2") {
      taskManager.tasks.forEach((t) {
        String condition = t.isCompleted ? "✅" : "❌";
        print("${t.id} | ${t.title} | ${t.description} | $condition");
      });
      continue;
    } else if (input == "3") {
      print("Id to delete:");
      var input = int.tryParse(getUserInput());

      if (input == null) {
        print("Ungültige Id");
        continue;
      }

      await taskManager.deleteTask(id: input);
    } else if (input == "4") {
      print("Task to edit (id):");
      var taskIdSelection = int.tryParse(getUserInput());

      if (taskIdSelection == null ||
          taskIdSelection < 1 ||
          !taskManager.tasks.any((t) => t.id == taskIdSelection)) {
        print("Bitte eine gültige id eingeben");
        continue;
      }

      print("Field to edit:\n1 title\n2 description\n3 completed");
      var fieldSelection = getUserInput();
      print("change:");
      dynamic change = getUserInput();

      await taskManager.editTask(
        taskIdSelection: taskIdSelection,
        fieldSelection: fieldSelection,
        change: change,
      );
    } else if (input == "5") {
      isRunning = false;
    }
  }
}
