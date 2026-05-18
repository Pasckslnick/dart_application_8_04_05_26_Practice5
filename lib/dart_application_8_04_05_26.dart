import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';




abstract class Identity {
  String get id;
}




class Client implements Identity {
  @override
  final String id;
  final String name;
  final String surname;
  final String phoneNumber;

  const Client({
    required this.id,
    required this.name,
    required this.surname,
    required this.phoneNumber,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'surname': surname,
      'phone_number': phoneNumber,
    };
  }

  factory Client.fromMap(Map<String, dynamic> map) {
    return Client(
      id: map['id'] as String,
      name: map['name'] as String,
      surname: map['surname'] as String,
      phoneNumber: map['phone_number'] as String,
    );
  }


  @override
  String get ToString => '$name $surname - ($phoneNumber)';



}



class BeautiService implements Identity {
  @override
  final String id;
  final String title;
  final double price;
  final int durationMinutes;


  const BeautiService({
    required this.id,
    required this.title,
    required this.price,
    required this.durationMinutes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'duration_minutes': durationMinutes,
    };
  }

  factory BeautiService.fromMap(Map<String, dynamic> map) {
    return BeautiService(
      id: map['id'] as String,
      title: (map['title']) as String,
      price: _asDouble(map['price']) as double,
      durationMinutes: map['duration_minutes'] as int,
    );
  }


  static double _asDouble(value) {
    if (value is double) {
      return value.toDouble();
    }
    throw FormatException('Cannot convert $value to double');
  }



  @override
  String get ToString => '$title - \$${price.toStringAsFixed(2)}';

}


class Appointment implements Identity {
  @override
  final String id;
  final String clientId;
  final String serviceId;
  final DateTime appointmentTime;

  const Appointment({
    required this.id,
    required this.clientId,
    required this.serviceId,
    required this.appointmentTime,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'client_id': clientId,
      'service_id': serviceId,
      'appointment_time': appointmentTime.toIso8601String(),
    };
  }

  factory Appointment.fromMap(Map<String, dynamic> map) {
    return Appointment(
      id: map['id'] as String,
      clientId: map['client_id'] as String,
      serviceId: map['service_id'] as String,
      appointmentTime: DateTime.parse(map['appointment_time'] as String),
    );
  }

  @override
  String get ToString => 'Appointment for client $clientId with service $serviceId at ${appointmentTime.toIso8601String()}';
}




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
  







// CRUD operations for Appointments
  void insertAppointment(Appointment appointment) {
    _db.execute('''
      INSERT INTO appointments (id, client_id, service_id, appointment_time) VALUES (?, ?, ?, ?);
    ''', [appointment.id, appointment.clientId, appointment.serviceId, appointment.appointmentTime.toIso8601String()]);
  }

  List<Appointment> getAppointments() {
    final result = _db.select('SELECT * FROM appointments;');
    return result.map((row) => Appointment.fromMap(row)).toList();
  }

  Appointment? getAppointmentById(String id) {
    final result = _db.select('SELECT * FROM appointments WHERE id = ?;', [id]);
    return result.isNotEmpty ? Appointment.fromMap(result.first) : null;
  }

  void updateAppointment(Appointment appointment) {
    _db.execute('''
      UPDATE appointments SET client_id = ?, service_id = ?, appointment_time = ? WHERE id = ?;
    ''', [appointment.clientId, appointment.serviceId, appointment.appointmentTime.toIso8601String(), appointment.id]);
  }

  void deleteAppointment(String id) {
    _db.execute('DELETE FROM appointments WHERE id = ?;', [id]);
  }


}



void main() {
  final salonDb = SalonDatabase.inApp();

  final client_1 = Client(id: '1', name: 'John', surname: 'Doe', phoneNumber: '1234567890');
  final client_2 = Client(id: "2", name: 'Kirik', surname: 'Pipirik', phoneNumber: '88005553535');
  final service_1 = BeautiService(id: '1', title: 'Haircut', price: 25.0, durationMinutes: 30);
  final service_2 = BeautiService(id: '2', title: 'Breakfast', price: 158.00, durationMinutes: 60);
  final appointment_1 = Appointment(id: '1', clientId: client_1.id, serviceId: service_1.id, appointmentTime: DateTime.now());
  final appointment_2 = Appointment(id: '1', clientId: client_2.id, serviceId: service_2.id, appointmentTime: DateTime(2026,05,8,15,20,0));



  print(client_1.ToString);
  print(service_1.ToString);
  print(appointment_1.ToString);

  print(client_2);
  print(service_2);
  print(appointment_2);

  salonDb.close();
}