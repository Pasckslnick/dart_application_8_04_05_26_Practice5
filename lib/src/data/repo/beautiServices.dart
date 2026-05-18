import 'package:dart_application_8_04_05_26/src/domain/models/appointment.dart';
import 'package:dart_application_8_04_05_26/src/domain/models/client.dart';
import 'package:dart_application_8_04_05_26/src/domain/models/beauty.dart';
import 'package:dart_application_8_04_05_26/src/data/database.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:path/path.dart' as p;



// CRUD operations for BeautiServices
  void insertBeautiService(BeautiService service) {
    _db.execute('''
      INSERT INTO beauti_services (id, title, price, duration_minutes) VALUES (?, ?, ?, ?);
    ''', [service.id, service.title, service.price, service.durationMinutes]);
  }

  List<BeautiService> getBeautiServices() {
    final result = _db.select('SELECT * FROM beauti_services;');
    return result.map((row) => BeautiService.fromMap(row)).toList();
  }

  BeautiService? getBeautiServiceById(String id) {
    final result = _db.select('SELECT * FROM beauti_services WHERE id = ?;', [id]);
    return result.isNotEmpty ? BeautiService.fromMap(result.first) : null;
  }

  void updateBeautiService(BeautiService service) {
    _db.execute('''
      UPDATE beauti_services SET title = ?, price = ?, duration_minutes = ? WHERE id = ?;
    ''', [service.title, service.price, service.durationMinutes, service.id]);
  }
  void deleteBeautiService(String id) {
    _db.execute('DELETE FROM beauti_services WHERE id = ?;', [id]);
  }
  