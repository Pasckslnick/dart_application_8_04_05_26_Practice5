import 'identity.dart';

class Car implements Identity {
  @override
  final String id;
  final String brand;
  final String model;
  final String licensePlate;
  final int year;
  final double price;
  final bool available;

  const Car({
    required this.id,
    required this.brand,
    required this.model,
    required this.licensePlate,
    required this.year,
    required this.price,
    required this.available,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'brand': brand,
      'model': model,
      'license_plate': licensePlate,
      'year': year,
      'price': price,
      'available': available ? 1 : 0,
    };
  }

  factory Car.fromMap(Map<String, dynamic> map) {
    return Car(
      id: map['id'] as String,
      brand: map['brand'] as String,
      model: map['model'] as String,
      licensePlate: map['license_plate'] as String,
      year: map['year'] as int,
      price: _asDouble(map['price']),
      available: (map['available'] as int) == 1,
    );
  }

  static double _asDouble(dynamic value) {
    if (value is double) {
      return value;
    } else if (value is int) {
      return value.toDouble();
    } else if (value is String) {
      return double.parse(value);
    }
    throw FormatException('Cannot convert $value to double');
  }

  @override
  String toString() =>
      '[$id] $brand $model ($year) - \$${price.toStringAsFixed(2)}';
}
