
import 'dart:convert';

import 'package:get/get_connect/http/src/response/response.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sixam_mart/api/api_client.dart';
import 'package:sixam_mart/api/local_client.dart';
import 'package:sixam_mart/common/enums/data_source_enum.dart';
import 'package:sixam_mart/common/models/response_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/selected_cars_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/taxi_banner_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/taxi_coupon_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/top_rated_cars_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/vehicle_category_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/vehicle_details_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/repositories/taxi_home_repository_interface.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_favourite/domain/repositories/taxi_favourite_repository_interface.dart';
import 'package:sixam_mart/util/app_constants.dart';

class TaxiFavouriteRepository implements TaxiFavouriteRepositoryInterface {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;
  TaxiFavouriteRepository({required this.sharedPreferences, required this.apiClient});

  @override
  Future<ResponseModel> add(dynamic a, {bool isProvider = false, int? id}) async {
    ResponseModel responseModel;
    Response response = await apiClient.postData('${AppConstants.addTaxiWishListUri}?${isProvider ? 'provider_id=' : 'id='}$id', null, handleError: false);
    print('==================ADDDDFAV ${response.body}');
    if (response.statusCode == 200) {
      responseModel = ResponseModel(true, response.body['message']);
    } else {
      responseModel = ResponseModel(false, response.statusText);
    }
    return responseModel;
  }

  @override
  Future<ResponseModel> delete(int? id, {bool isProvider = false}) async {
    ResponseModel responseModel;
    Response response = await apiClient.deleteData('${AppConstants.removeTaxiWishListUri}?${isProvider ? 'provider_id=' : 'id='}$id', handleError: false);
    print('==================DELLLL ${response.body}');
    if (response.statusCode == 200) {
      responseModel = ResponseModel(true, response.body['message']);
    } else {
      responseModel = ResponseModel(false, response.statusText);
    }
    return responseModel;
  }

  @override
  Future<Response> getList({int? offset}) async {
    return await apiClient.getData(AppConstants.getTaxiWishListUri);
  }

  @override
  Future get(String? id) {
    // TODO: implement get
    throw UnimplementedError();
  }

  @override
  Future update(Map<String, dynamic> body, int? id) {
    // TODO: implement update
    throw UnimplementedError();
  }
}