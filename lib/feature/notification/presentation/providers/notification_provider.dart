import 'package:flutter/foundation.dart';
import 'package:notification_firebase/feature/notification/domain/usecase/get_fcm_token_use_case.dart';
import 'package:notification_firebase/feature/notification/domain/usecase/initialize_fcm_listener_use_case.dart';
import 'package:notification_firebase/feature/security/domain/entities/user_entity.dart';
import 'package:notification_firebase/feature/security/domain/usecase/get_user_data_usecase.dart';

class NotificationProvider with ChangeNotifier{
  final GetUserDataUsecase getUserDataUsecase;
  final InitializeFcmListenerUseCase initializeFcmListenerUseCase;
  final GetFcmTokenUseCase getFcmTokenUseCase;

  NotificationProvider({
    required this.getUserDataUsecase,
    required this.getFcmTokenUseCase,
    required this.initializeFcmListenerUseCase,
  });

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  UserEntity? _user;
  UserEntity? get user => _user;

  String? _fcmToken;
  String? get fcmToken => _fcmToken;

  Future<void> initialize() async{
    _isLoading = true;
    notifyListeners();

    await initializeFcmListenerUseCase();

    _fcmToken = await getFcmTokenUseCase();

    await loadUserData();
  }

  Future<void> loadUserData() async{
    print("Cargando datos de usuario...");
    _user = await getUserDataUsecase();
    _isLoading = false;
    notifyListeners();
    print("Datos de usuario cargados. Usuario es: ${_user == null ? 'nulo' : 'encontrado'}");
  }
}