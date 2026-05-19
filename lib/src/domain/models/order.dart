import 'identity.dart';

class Order implements Identity {
  @override
  final String id;
  final String clientId;
  final String carId;
  final String managerId;
  final DateTime orderDate;
  final DateTime deliveryDate;
  final String status;
  final double totalPrice;

  const Order({
    required this.id,
    required this.clientId,
    required this.carId,
    required this.managerId,
    required this.orderDate,
    required this.deliveryDate,
    required this.status,
    required this.totalPrice,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'client_id': clientId,
      'car_id': carId,
      'manager_id': managerId,
      'order_date': orderDate.toIso8601String(),
      'delivery_date': deliveryDate.toIso8601String(),
      'status': status,
      'total_price': totalPrice,
    };
  }

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      id: map['id'] as String,
      clientId: map['client_id'] as String,
      carId: map['car_id'] as String,
      managerId: map['manager_id'] as String,
      orderDate: DateTime.parse(map['order_date'] as String),
      deliveryDate: DateTime.parse(map['delivery_date'] as String),
      status: map['status'] as String,
      totalPrice: _asDouble(map['total_price']),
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
      '[$id] Client: $clientId, Car: $carId, Manager: $managerId, Status: $status';
}
