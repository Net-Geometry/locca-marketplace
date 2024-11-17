
import 'package:sixam_mart/local/cache_response.dart';

final database = AppDatabase();

class DbHelper{
  static insertOrUpdate({required String id, required CacheResponseCompanion data, required int moduleId}) async {
    final response = await database.getCacheResponseById(id, moduleId);

    if(response != null){
      await database.updateCacheResponse(id, data);
    }else{
      await database.insertCacheResponse(data);
    }
  }
}