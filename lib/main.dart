import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:notification_firebase/core/router/app_routes.dart';
import 'package:notification_firebase/feature/security/domain/usecase/delete_all_data_use_case.dart';
import 'core/di/service_locator.dart' as di;

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  di.initServiceLocator();
  
  print("Background Handler: Mensaje recibido: ${message.data}");

  if (message.data['action'] == 'wipe_data') {
    print("Background Handler: ¡Orden de borrado recibida!");
    
    final deleteAllData = di.sl<DeleteAllDataUseCase>(); 
    await deleteAllData();
    
    print("Background Handler: ¡Datos sensibles eliminados remotamente!");
  }
}

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  di.initServiceLocator();

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
    );
  }
}
