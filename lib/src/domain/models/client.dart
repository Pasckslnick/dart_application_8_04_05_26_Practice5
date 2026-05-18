import 'Indentity.dart';





class Client implements Identity {
  @override
  final String id;
  final String name;
  final String surname;
  final String phoneNumber;

  const Client({
    required this.id,
    required this.name,
    required this.surname,
    required this.phoneNumber,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'surname': surname,
      'phone_number': phoneNumber,
    };
  }

  factory Client.fromMap(Map<String, dynamic> map) {
    return Client(
      id: map['id'] as String,
      name: map['name'] as String,
      surname: map['surname'] as String,
      phoneNumber: map['phone_number'] as String,
    );
  }

  @override
  String get ToString => '$name $surname - ($phoneNumber)';



}