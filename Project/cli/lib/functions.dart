import 'dart:io';

String showMenu() {
  print("Choose an option:");
  print(
    "1. create Task\n2. show Tasks\n3. delete Task\n4. edit task\n5. cancel",
  );

  var input = stdin.readLineSync();

  if (input == null || input.isEmpty) {
    throw FormatException("Eingabe ungültig");
  }

  return input;
}

(String, String) createTaskUserInput() {
  print("Title:");
  var title = stdin.readLineSync();
  if (title == null || title.isEmpty) {
    throw FormatException("Bitte einen Titel angeben");
  }
  print("Description:");
  var description = stdin.readLineSync();
  if (description == null || description.isEmpty) {
    throw FormatException("Bitte eine Beschreibung angeben");
  }

  print("Aufgabe erstellt!");
  return (title, description);
}

String getUserInput() {
  return stdin.readLineSync() ?? "";
}
