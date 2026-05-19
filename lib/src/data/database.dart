import 'package:sqlite3/sqlite3.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

class SalonDatabase {
  final Database _db;

  Database get db => _db;

  SalonDatabase(String dbPath) : _db = sqlite3.open(dbPath) {
    _db.execute('PRAGMA foreign_keys = ON;');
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
      CREATE TABLE IF NOT EXISTS cars (
        id TEXT PRIMARY KEY,
        brand TEXT NOT NULL,
        model TEXT NOT NULL,
        license_plate TEXT NOT NULL,
        year INTEGER NOT NULL,
        price REAL NOT NULL,
        available INTEGER NOT NULL
      );
    ''');

    _db.execute('''
      CREATE TABLE IF NOT EXISTS managers (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        surname TEXT NOT NULL,
        phone_number TEXT NOT NULL,
        email TEXT NOT NULL,
        hire_date TEXT NOT NULL
      );
    ''');

    _db.execute('''
      CREATE TABLE IF NOT EXISTS orders (
        id TEXT PRIMARY KEY,
        client_id TEXT NOT NULL,
        car_id TEXT NOT NULL,
        manager_id TEXT NOT NULL,
        order_date TEXT NOT NULL,
        delivery_date TEXT NOT NULL,
        status TEXT NOT NULL,
        total_price REAL NOT NULL,
        FOREIGN KEY (client_id) REFERENCES clients(id),
        FOREIGN KEY (car_id) REFERENCES cars(id),
        FOREIGN KEY (manager_id) REFERENCES managers(id)
      );
    ''');

    _db.execute('''
      CREATE TABLE IF NOT EXISTS test_drives (
        id TEXT PRIMARY KEY,
        client_id TEXT NOT NULL,
        car_id TEXT NOT NULL,
        manager_id TEXT NOT NULL,
        test_drive_date TEXT NOT NULL,
        duration_minutes INTEGER NOT NULL,
        status TEXT NOT NULL,
        FOREIGN KEY (client_id) REFERENCES clients(id),
        FOREIGN KEY (car_id) REFERENCES cars(id),
        FOREIGN KEY (manager_id) REFERENCES managers(id)
      );
    ''');
  }

  void close() {
    _db.close();
  }
}
