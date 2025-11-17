import 'package:notification_firebase/feature/notification/domain/repository/notification_repository.dart';

class InitializeFcmListenerUseCase {
  final NotificationRepository repository;

  InitializeFcmListenerUseCase(this.repository);

  Future<void> call() async{
    await repository.initialize();
  }
}