import 'package:notification_firebase/feature/security/domain/entities/user_entity.dart';

abstract class UserRepository {
  Future<void> saveUserData(UserEntity user);
  Future<UserEntity?> getUserData();
  Future<void> deleteAllData();
}