import 'dart:convert';

import 'package:get/get.dart';
import 'package:sixam_mart/common/enums/data_source_enum.dart';
import 'package:drift/drift.dart' as drift;
import 'package:sixam_mart/helper/db_helper.dart';
import 'package:sixam_mart/local/cache_response.dart';

class LocalClient {

  static Future<CacheResponseData?> organize(DataSourceEnum source, String cacheId, String? responseBody, Map<String, String>? header) async {
    switch(source) {
      case DataSourceEnum.client:
        try{
          print('==========cache data : endpoint banner=${cacheId}, '
              'header= ${header.toString()}'
              'response= ${responseBody}');

          DbHelper.insertOrUpdate(
            id: cacheId,
            data: CacheResponseCompanion(
              endPoint: drift.Value(cacheId),
              header: drift.Value(header.toString()),
              response: drift.Value(responseBody??''),
            ),
          );
        } catch(e) {
          print('=====error occure in repo api bannaer add: $e');
        }
      case DataSourceEnum.local:
        try {
          final CacheResponseData? cacheResponseData = await database.getCacheResponseById(cacheId);
          return cacheResponseData;

        } catch (e) {
          print('=====error occur in repo local banner: $e');
        }
    }
    return null;
  }
}