import '../../domain/models/manager.dart';
import 'package:sqlite3/sqlite3.dart';

class ManagersRepo {
  final Database db;

  ManagersRepo(this.db);

  void insertManager(Manager manager) {
    db.execute(
      'INSERT INTO managers (id, name, surname, phone_number, email, hire_date) VALUES (?, ?, ?, ?, ?, ?);',
      [manager.id, manager.name, manager.surname, manager.phoneNumber, manager.email, manager.hireDate.toIso8601String()],
    );
  }

  List<Manager> getManagers() {
    final result = db.select('SELECT * FROM managers;');
    return result.map((row) => Manager.fromMap(row)).toList();
  }

  Manager? getManagerById(String id) {
    final result = db.select('SELECT * FROM managers WHERE id = ?;', [id]);
    return result.isNotEmpty ? Manager.fromMap(result.first) : null;
  }

  void updateManager(Manager manager) {
    db.execute(
      'UPDATE managers SET name = ?, surname = ?, phone_number = ?, email = ?, hire_date = ? WHERE id = ?;',
      [manager.name, manager.surname, manager.phoneNumber, manager.email, manager.hireDate.toIso8601String(), manager.id],
    );
  }

  void deleteManager(String id) {
    db.execute('DELETE FROM managers WHERE id = ?;', [id]);
  }
}
