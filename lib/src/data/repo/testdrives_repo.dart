import '../../domain/models/testdrive.dart';
import 'package:sqlite3/sqlite3.dart';

class TestDrivesRepo {
  final Database db;

  TestDrivesRepo(this.db);

  void insertTestDrive(TestDrive testDrive) {
    db.execute(
      'INSERT INTO test_drives (id, client_id, car_id, manager_id, test_drive_date, duration_minutes, status) VALUES (?, ?, ?, ?, ?, ?, ?);',
      [testDrive.id, testDrive.clientId, testDrive.carId, testDrive.managerId, testDrive.testDriveDate.toIso8601String(), testDrive.durationMinutes, testDrive.status],
    );
  }

  List<TestDrive> getTestDrives() {
    final result = db.select('SELECT * FROM test_drives;');
    return result.map((row) => TestDrive.fromMap(row)).toList();
  }

  List<TestDrive> getTestDrivesByClient(String clientId) {
    final result = db.select('SELECT * FROM test_drives WHERE client_id = ?;', [clientId]);
    return result.map((row) => TestDrive.fromMap(row)).toList();
  }

  List<TestDrive> getTestDrivesByStatus(String status) {
    final result = db.select('SELECT * FROM test_drives WHERE status = ?;', [status]);
    return result.map((row) => TestDrive.fromMap(row)).toList();
  }

  TestDrive? getTestDriveById(String id) {
    final result = db.select('SELECT * FROM test_drives WHERE id = ?;', [id]);
    return result.isNotEmpty ? TestDrive.fromMap(result.first) : null;
  }

  void updateTestDrive(TestDrive testDrive) {
    db.execute(
      'UPDATE test_drives SET client_id = ?, car_id = ?, manager_id = ?, test_drive_date = ?, duration_minutes = ?, status = ? WHERE id = ?;',
      [testDrive.clientId, testDrive.carId, testDrive.managerId, testDrive.testDriveDate.toIso8601String(), testDrive.durationMinutes, testDrive.status, testDrive.id],
    );
  }

  void deleteTestDrive(String id) {
    db.execute('DELETE FROM test_drives WHERE id = ?;', [id]);
  }
}
