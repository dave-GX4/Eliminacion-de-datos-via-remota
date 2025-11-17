import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/user_model.dart';

abstract class SecurityLocalDataSource {
  Future<void> saveUserData(UserModel user);
  Future<UserModel?> getUserData();
  Future<void> deleteAllData();
}

const CACHED_USER_DATA = 'CACHED_USER_DATA';

class SecurityLocalDataSourceImpl implements SecurityLocalDataSource {
  final FlutterSecureStorage secureStorage;

  SecurityLocalDataSourceImpl({required this.secureStorage});

  @override
  Future<void> saveUserData(UserModel user) {
    return secureStorage.write(
      key: CACHED_USER_DATA,
      value: json.encode(user.toJson()),
    );
  }

  @override
  Future<UserModel?> getUserData() async {
    final jsonString = await secureStorage.read(key: CACHED_USER_DATA);
    if (jsonString != null){
      return UserModel.fromJson(json.decode(jsonString)); 
    } else{
      return null;
    }
  }

  @override
  Future<void> deleteAllData() async{
    return secureStorage.deleteAll();
  }
}