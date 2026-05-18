import 'Indentity.dart';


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
