import 'Indentity.dart';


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

