import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:notification_firebase/feature/security/domain/usecase/delete_all_data_use_case.dart';

void _handleForegroundMessage(RemoteMessage message, DeleteAllDataUseCase deleteAllData){
  print('¡Mensaje recibido en primer plano!: ${message.data}');

  if (message.data['action'] == 'wipe_data'){
    print('¡Orden de borrado recibida en primer plano!');
    deleteAllData();
  }
}

abstract class NotificationRemoteDataSource {
  Future<void> initialize(DeleteAllDataUseCase deleteAllData);
  Future<String?> getFcmToken();
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final FirebaseMessaging _firebaseMessaging;

  NotificationRemoteDataSourceImpl({required FirebaseMessaging firebaseMessaging}): _firebaseMessaging = firebaseMessaging;

  @override
  Future<void> initialize(DeleteAllDataUseCase deleteAllData) async {
    await _firebaseMessaging.requestPermission();

    FirebaseMessaging.onMessage.listen((message) {
      _handleForegroundMessage(message, deleteAllData);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      _handleForegroundMessage(message, deleteAllData);
    });
  }

  @override
  Future<String?> getFcmToken() async {
    final token = await _firebaseMessaging.getToken();
    print('TOKEN FCM: $token');
    return token;
  }
}