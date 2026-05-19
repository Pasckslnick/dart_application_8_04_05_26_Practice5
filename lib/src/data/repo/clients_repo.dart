import '../../domain/models/client.dart';
import 'package:sqlite3/sqlite3.dart';

class ClientsRepo {
  final Database db;

  ClientsRepo(this.db);

  void insertClient(Client client) {
    db.execute(
      'INSERT INTO clients (id, name, surname, phone_number) VALUES (?, ?, ?, ?);',
      [client.id, client.name, client.surname, client.phoneNumber],
    );
  }

  List<Client> getClients() {
    final result = db.select('SELECT * FROM clients;');
    return result.map((row) => Client.fromMap(row)).toList();
  }

  Client? getClientById(String id) {
    final result = db.select('SELECT * FROM clients WHERE id = ?;', [id]);
    return result.isNotEmpty ? Client.fromMap(result.first) : null;
  }

  void updateClient(Client client) {
    db.execute(
      'UPDATE clients SET name = ?, surname = ?, phone_number = ? WHERE id = ?;',
      [client.name, client.surname, client.phoneNumber, client.id],
    );
  }

  void deleteClient(String id) {
    db.execute('DELETE FROM clients WHERE id = ?;', [id]);
  }
}
