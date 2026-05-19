import 'package:dart_application_8_04_05_26/src/domain/models/car.dart';
import 'package:dart_application_8_04_05_26/src/domain/models/client.dart';
import 'package:test/test.dart';

void main() {
  test('Client toMap/fromMap roundtrip', () {
    const client = Client(
      id: 'c1',
      name: 'Иван',
      surname: 'Петров',
      phoneNumber: '89001234567',
    );

    final map = client.toMap();
    final restored = Client.fromMap(map);

    expect(restored.id, client.id);
    expect(restored.name, client.name);
    expect(restored.surname, client.surname);
    expect(restored.phoneNumber, client.phoneNumber);
  });

  test('Car toMap/fromMap roundtrip', () {
    const car = Car(
      id: 'car1',
      brand: 'Zeekr',
      model: '001',
      licensePlate: 'A001AA',
      year: 2024,
      price: 3500000,
      available: true,
    );

    final map = car.toMap();
    final restored = Car.fromMap(map);

    expect(restored.id, car.id);
    expect(restored.brand, car.brand);
    expect(restored.model, car.model);
    expect(restored.licensePlate, car.licensePlate);
    expect(restored.year, car.year);
    expect(restored.price, car.price);
    expect(restored.available, car.available);
  });
}
