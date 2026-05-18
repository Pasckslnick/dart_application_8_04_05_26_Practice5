import 'package:dart_application_8_04_05_26/src/domain/models/appointment.dart';
import 'package:dart_application_8_04_05_26/src/domain/models/client.dart';
import 'package:dart_application_8_04_05_26/src/domain/models/beauty.dart';
import 'package:dart_application_8_04_05_26/src/data/database.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:path/path.dart' as p;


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