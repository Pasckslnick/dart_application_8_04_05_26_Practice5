import 'package:dart_application_8_04_05_26/src/data/database.dart';
import 'package:dart_application_8_04_05_26/src/domain/models/appointment.dart';
import 'package:dart_application_8_04_05_26/src/domain/models/beauty.dart';
import 'package:dart_application_8_04_05_26/src/domain/models/client.dart';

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