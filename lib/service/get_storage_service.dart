import 'package:get_storage/get_storage.dart';

class GetStorageService {
  static Future<void> writeToCahe({
    required String key,
    required dynamic data,
  }) async {
    try {
      await GetStorage().write(key, data).onError((error, stak) {
        throw Exception();
      });
    } catch (e) {
      print('Cachga yozishda muamo $e');
    }
  }
  static String? readData (String key){
    return GetStorage().read(key);
  }
}
