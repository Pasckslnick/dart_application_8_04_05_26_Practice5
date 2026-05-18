import 'package:sqlite3/sqlite3.dart';
import 'package:path/path.dart' as p;
import 'dart:io';


class SalonDatabase {
  final Database _db;

  Database get db => _db;

  SalonDatabase(String dbPath):_db = sqlite3.open(dbPath) {
    _createTables();
  }


  factory SalonDatabase.inApp() {
    final path = p.join(Directory.current.path, 'salon_database.db');
    return SalonDatabase(path);
  }


  void _createTables() {
    _db.execute('''
      CREATE TABLE IF NOT EXISTS clients (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        surname TEXT NOT NULL,
        phone_number TEXT NOT NULL
      );
    ''');

    _db.execute('''
      CREATE TABLE IF NOT EXISTS beauti_services (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        price REAL NOT NULL,
        duration_minutes INTEGER NOT NULL
      );
    ''');

    _db.execute('''
      CREATE TABLE IF NOT EXISTS appointments (
        id TEXT PRIMARY KEY,
        client_id TEXT NOT NULL,
        service_id TEXT NOT NULL,
        appointment_time TEXT NOT NULL,
        FOREIGN KEY (client_id) REFERENCES clients(id),
        FOREIGN KEY (service_id) REFERENCES beauti_services(id)
      );
    ''');
  }




  void close() {
    _db.dispose();
  }

}