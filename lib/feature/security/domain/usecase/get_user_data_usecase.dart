import 'package:notification_firebase/feature/security/domain/entities/user_entity.dart';
import 'package:notification_firebase/feature/security/domain/repository/user_repository.dart';

class GetUserDataUsecase {
  final UserRepository repository;

  GetUserDataUsecase( this.repository);

  Future<UserEntity?> call() async{
    return await repository.getUserData();
  }
}