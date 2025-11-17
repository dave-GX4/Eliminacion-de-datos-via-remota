import 'package:notification_firebase/feature/security/domain/entities/user_entity.dart';
import 'package:notification_firebase/feature/security/domain/repository/user_repository.dart';

class SaveUserDataUsecase {
  final UserRepository repository;

  SaveUserDataUsecase( this.repository );

  Future<void> call(UserEntity user) async {
    return await repository.saveUserData(user);
  }
}