import '../../domain/entities/user_entity.dart';
import '../../domain/repository/user_repository.dart';
import '../datasource/security_local_data_source.dart';
import '../models/user_model.dart';

class SecurityRepositoryImpl implements UserRepository{
  final SecurityLocalDataSource localDataSource;

  SecurityRepositoryImpl({required this.localDataSource});
  
  @override
  Future<void> saveUserData(UserEntity user) async{
    final userModel = UserModel(
      name: user.name, 
      email: user.email, 
      phone: user.phone, 
      cardNumber: user.cardNumber, 
      cvc: user.cvc
    );
    await localDataSource.saveUserData(userModel);
  }

  @override
  Future<UserEntity?> getUserData() async {
    return await localDataSource.getUserData();
  }

  @override
  Future<void> deleteAllData() async {
    await localDataSource.deleteAllData();
  }
}