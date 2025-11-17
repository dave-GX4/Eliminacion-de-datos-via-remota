import 'package:flutter/material.dart';
import 'package:notification_firebase/feature/security/domain/entities/user_entity.dart';
import 'package:notification_firebase/feature/security/domain/usecase/save_user_data_usecase.dart';

class SecurityProvider extends ChangeNotifier {
  final SaveUserDataUsecase saveUserData;

  SecurityProvider({required this.saveUserData});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<bool> saveData(String name, String email, String phone, String cardNumber, String cvc) async {
    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final user = UserEntity(
        name: name, 
        email: email, 
        phone: phone, 
        cardNumber: cardNumber, 
        cvc: cvc
      );
      
      await saveUserData(user);

      _isLoading = false;

      notifyListeners();

      return true;
    } catch (e) {
      _errorMessage = 'Error al guardar los datos';
      _isLoading = false;

      notifyListeners();

      return false;
    }
  }
}