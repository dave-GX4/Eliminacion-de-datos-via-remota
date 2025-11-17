import 'package:notification_firebase/feature/security/domain/repository/user_repository.dart';

class DeleteAllDataUseCase {
  final UserRepository repository;

  DeleteAllDataUseCase(this.repository);

  Future<void> call() async{
    return await repository.deleteAllData();
  }
}