import 'package:dart_application_8_04_05_26/src/domain/models/appointment.dart';
import 'package:dart_application_8_04_05_26/src/domain/models/client.dart';
import 'package:dart_application_8_04_05_26/src/domain/models/beauty.dart';
import 'package:dart_application_8_04_05_26/src/data/database.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:path/path.dart' as p;


// CRUD operations for Clients
  void insertClient(Client client) {
    _db.execute('''
      INSERT INTO clients (id, name, surname, phone_number) VALUES (?, ?, ?, ?);
    ''', [client.id, client.name, client.surname, client.phoneNumber]);
  }

  List<Client> getClients() {
    final result = _db.select('SELECT * FROM clients;');
    return result.map((row) => Client.fromMap(row)).toList();
  }

  Client? getClientById(String id) {
    final result = _db.select('SELECT * FROM clients WHERE id = ?;', [id]);

    return result.isNotEmpty ? Client.fromMap(result.first) : null;
  }

  void updateClient(Client client) {
    _db.execute('''
      UPDATE clients SET name = ?, surname = ?, phone_number = ? WHERE id = ?;
    ''', [client.name, client.surname, client.phoneNumber, client.id]);
  }

  void deleteClient(String id) {
    _db.execute('DELETE FROM clients WHERE id = ?;', [id]);
    }
