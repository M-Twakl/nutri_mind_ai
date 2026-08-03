import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class CacheHelper {
  static final storage = FlutterSecureStorage(

    aOptions: AndroidOptions(),

  );

  static Future<String?> getToken ()async{
    return await storage.read(key: 'token');
  }

  static Future<void> saveToken (String token)async{
     await storage.write(key: 'token',value: token);
  }

  static Future<void> deleteToken ()async{
     await storage.delete(key: 'token');
  }

}