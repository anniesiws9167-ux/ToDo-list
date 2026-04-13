import 'dart:io';

void main() {
  List<String> tasks = [];

  while (true) {
    print('\n----- TO-DO LIST -----');
    print('1. Add Task');
    print('2. View Tasks');
    print('3. Delete Task');
    print('4. Exit');
    stdout.write('Choose an option: ');

    String choice = stdin.readLineSync() ?? '';

    switch (choice) {
      case '1':
        stdout.write('Enter task: ');
        String task = stdin.readLineSync() ?? '';
        if (task.isNotEmpty) {
          tasks.add(task);
          print('Task added.');
        } else {
          print('Task cannot be empty.');
        }
        break;

      case '2':
        if (tasks.isEmpty) {
          print('No tasks found.');
        } else {
          print('\nYour Tasks:');
          for (int i = 0; i < tasks.length; i++) {
            print('${i + 1}. ${tasks[i]}');
          }
        }
        break;

      case '3':
        if (tasks.isEmpty) {
          print('No tasks to delete.');
        } else {
          print('\nYour Tasks:');
          for (int i = 0; i < tasks.length; i++) {
            print('${i + 1}. ${tasks[i]}');
          }
          stdout.write('Enter task number to delete: ');
          int? index = int.tryParse(stdin.readLineSync() ?? '');
          if (index != null && index >= 1 && index <= tasks.length) {
            tasks.removeAt(index - 1);
            print('Task deleted.');
          } else {
            print('Invalid task number.');
          }
        }
        break;

      case '4':
        print('Exiting...');
        return;

      default:
        print('Invalid option. Try again.');
    }
  }
}