import '../../domain/models/car.dart';
import 'package:sqlite3/sqlite3.dart';

class CarsRepo {
  final Database db;

  CarsRepo(this.db);

  void insertCar(Car car) {
    db.execute(
      'INSERT INTO cars (id, brand, model, license_plate, year, price, available) VALUES (?, ?, ?, ?, ?, ?, ?);',
      [car.id, car.brand, car.model, car.licensePlate, car.year, car.price, car.available ? 1 : 0],
    );
  }

  List<Car> getCars() {
    final result = db.select('SELECT * FROM cars;');
    return result.map((row) => Car.fromMap(row)).toList();
  }

  List<Car> getAvailableCars() {
    final result = db.select('SELECT * FROM cars WHERE available = 1;');
    return result.map((row) => Car.fromMap(row)).toList();
  }

  Car? getCarById(String id) {
    final result = db.select('SELECT * FROM cars WHERE id = ?;', [id]);
    return result.isNotEmpty ? Car.fromMap(result.first) : null;
  }

  void updateCar(Car car) {
    db.execute(
      'UPDATE cars SET brand = ?, model = ?, license_plate = ?, year = ?, price = ?, available = ? WHERE id = ?;',
      [car.brand, car.model, car.licensePlate, car.year, car.price, car.available ? 1 : 0, car.id],
    );
  }

  void deleteCar(String id) {
    db.execute('DELETE FROM cars WHERE id = ?;', [id]);
  }
}
