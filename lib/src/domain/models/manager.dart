import 'identity.dart';

class Manager implements Identity {
  @override
  final String id;
  final String name;
  final String surname;
  final String phoneNumber;
  final String email;
  final DateTime hireDate;

  const Manager({
    required this.id,
    required this.name,
    required this.surname,
    required this.phoneNumber,
    required this.email,
    required this.hireDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'surname': surname,
      'phone_number': phoneNumber,
      'email': email,
      'hire_date': hireDate.toIso8601String(),
    };
  }

  factory Manager.fromMap(Map<String, dynamic> map) {
    return Manager(
      id: map['id'] as String,
      name: map['name'] as String,
      surname: map['surname'] as String,
      phoneNumber: map['phone_number'] as String,
      email: map['email'] as String,
      hireDate: DateTime.parse(map['hire_date'] as String),
    );
  }

  @override
  String toString() => '[$id] $name $surname ($email)';
}
