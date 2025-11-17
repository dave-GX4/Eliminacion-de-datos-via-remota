import 'package:notification_firebase/feature/security/domain/entities/user_entity.dart';

class UserModel extends UserEntity{
  final String name;
  final String email;
  final String phone;
  final String cardNumber;
  final String cvc;

  const UserModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.cardNumber,
    required this.cvc,
  }): super(
    name: name,
    email: email,
    phone: phone,
    cardNumber: cardNumber,
    cvc: cvc
  );

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'cardNumber': cardNumber,
      'cvc': cvc,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json){
    return UserModel(
      name: json['name'], 
      email: json['email'], 
      phone: json['phone'], 
      cardNumber: json['cardNumber'], 
      cvc: json['cvc']
    );
  }
}