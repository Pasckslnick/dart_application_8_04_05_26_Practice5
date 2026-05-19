import 'identity.dart';

class TestDrive implements Identity {
  @override
  final String id;
  final String clientId;
  final String carId;
  final String managerId;
  final DateTime testDriveDate;
  final int durationMinutes;
  final String status;

  const TestDrive({
    required this.id,
    required this.clientId,
    required this.carId,
    required this.managerId,
    required this.testDriveDate,
    required this.durationMinutes,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'client_id': clientId,
      'car_id': carId,
      'manager_id': managerId,
      'test_drive_date': testDriveDate.toIso8601String(),
      'duration_minutes': durationMinutes,
      'status': status,
    };
  }

  factory TestDrive.fromMap(Map<String, dynamic> map) {
    return TestDrive(
      id: map['id'] as String,
      clientId: map['client_id'] as String,
      carId: map['car_id'] as String,
      managerId: map['manager_id'] as String,
      testDriveDate: DateTime.parse(map['test_drive_date'] as String),
      durationMinutes: map['duration_minutes'] as int,
      status: map['status'] as String,
    );
  }

  @override
  String toString() =>
      '[$id] Client: $clientId, Car: $carId, Manager: $managerId, Status: $status';
}
