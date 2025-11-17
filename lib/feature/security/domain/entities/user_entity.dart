import 'package:equatable/equatable.dart';

class UserEntity extends Equatable{
  final String name;
  final String email;
  final String phone;
  final String cardNumber;
  final String cvc;

  const UserEntity({
    required this.name,
    required this.email,
    required this.phone,
    required this.cardNumber,
    required this.cvc,
  });

  @override
  List<Object?> get props => [name, email, phone, cardNumber, cvc];
}