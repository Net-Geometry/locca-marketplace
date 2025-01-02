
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
import 'package:sixam_mart/util/app_constants.dart';

class TaxiHomeRepository implements TaxiHomeRepositoryInterface {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;
  TaxiHomeRepository({required this.sharedPreferences, required this.apiClient});

  @override
  Future<TopRatedCarsModel?> getTopRatedCarList(int offset, {required DataSourceEnum source}) async {
    TopRatedCarsModel? carsModel;
    String cacheId = '${AppConstants.getTopRatedCarsUri}?offset=$offset&limit=10';

    switch(source) {
      case DataSourceEnum.client:
        Response response = await apiClient.getData('${AppConstants.getTopRatedCarsUri}?offset=$offset&limit=10');
        if (response.statusCode == 200) {
          carsModel = TopRatedCarsModel.fromJson(response.body);
          LocalClient.organize(DataSourceEnum.client, cacheId, jsonEncode(response.body), apiClient.getHeader());
        }

      case DataSourceEnum.local:

        String? cacheResponseData = await LocalClient.organize(DataSourceEnum.local, cacheId, null, null);
        if(cacheResponseData != null) {
          carsModel = TopRatedCarsModel.fromJson(jsonDecode(cacheResponseData));
        }

    }
    return carsModel;
  }

  @override
  Future<TaxiBannerModel?> getTaxiBannerList({DataSourceEnum source = DataSourceEnum.local}) async {
    TaxiBannerModel? taxiBannerModel;
    String cacheId = AppConstants.getTaxiBannerUri;

    switch(source) {
      case DataSourceEnum.client:
        Response response = await apiClient.getData(AppConstants.getTaxiBannerUri);
        if (response.statusCode == 200) {

          taxiBannerModel = TaxiBannerModel.fromJson(response.body);
          LocalClient.organize(DataSourceEnum.client, cacheId, jsonEncode(response.body), apiClient.getHeader());
        }

      case DataSourceEnum.local:

        String? cacheResponseData = await LocalClient.organize(DataSourceEnum.local, cacheId, null, null);
        if(cacheResponseData != null) {
          taxiBannerModel = TaxiBannerModel.fromJson(jsonDecode(cacheResponseData));
        }

    }
    return taxiBannerModel;
  }

  @override
  Future<List<TaxiCouponModel>?> getTaxiCouponList({DataSourceEnum source = DataSourceEnum.local}) async {
    List<TaxiCouponModel>? coupons;
    String cacheId = AppConstants.getTaxiCouponUri;

    switch(source) {
      case DataSourceEnum.client:
        Response response = await apiClient.getData(AppConstants.getTaxiCouponUri);
        if (response.statusCode == 200) {
          coupons = [];
          response.body.forEach((v) {
            coupons!.add(TaxiCouponModel.fromJson(v));
          });
          LocalClient.organize(DataSourceEnum.client, cacheId, jsonEncode(response.body), apiClient.getHeader());
        }

      case DataSourceEnum.local:

        String? cacheResponseData = await LocalClient.organize(DataSourceEnum.local, cacheId, null, null);
        if(cacheResponseData != null) {
          coupons = [];
          jsonDecode(cacheResponseData).forEach((v) {
            coupons!.add(TaxiCouponModel.fromJson(v));
          });
        }

    }
    return coupons;
  }

  @override
  Future<VehicleModel?> getVehicleDetails({required int id}) async {
    VehicleModel? vehicleDetailsModel;

    Response response = await apiClient.getData('${AppConstants.getVehicleDetailsUri}/$id');
    if (response.statusCode == 200) {
      vehicleDetailsModel = VehicleModel.fromJson(response.body);
    }
    return vehicleDetailsModel;
  }

  @override
  Future<SelectedCarsModel?> getSelectedCars({required int offset, String? name, String? tripType,
    double? minPrice, double? maxPrice, List<int>? brandIds, List<int>? seatingCapacity,
    bool? airCondition, bool? nonAirCondition, List<int>? categoryIds}) async {

    SelectedCarsModel? selectedCarsModel;

    Response response = await apiClient.getData('${AppConstants.getSelectVehiclesUri}?name=$name&offset=$offset&limit=10'
        '&trip_typ=$tripType&min_price=$minPrice&max_price=$maxPrice&brand_ids=$brandIds&seating_capacity=$seatingCapacity&air_condition=${airCondition! ? 'true' : ''}&no_air_condition=${nonAirCondition! ? 'true' : ''}&category_ids=$categoryIds');
    if (response.statusCode == 200) {
      selectedCarsModel = SelectedCarsModel.fromJson(response.body);
    }
    return selectedCarsModel;
  }

  @override
  Future<List<String>?> getSearchSuggestions({required String? name}) async {
    List<String>? vehicles;

    Response response = await apiClient.getData('${AppConstants.getSearchVehicleSuggestionUri}?name=$name');
    if (response.statusCode == 200) {
      vehicles = [];
      response.body.forEach((v) {
        vehicles!.add(v);
      });
    }

    return vehicles;
  }

  @override
  Future<VehicleCategoryModel?> getVehicleCategories({required int offset}) async {
    VehicleCategoryModel? vehicleCategoryModel;

    Response response = await apiClient.getData('${AppConstants.getVehicleCategoriesUri}?offset=$offset&limit=25');
    if (response.statusCode == 200) {
      vehicleCategoryModel = VehicleCategoryModel.fromJson(response.body);
    }
    return vehicleCategoryModel;
  }

  @override
  Future<bool> saveSearchHistory(List<String> searchHistories) async {
    return await sharedPreferences.setStringList(AppConstants.taxiSearchHistory, searchHistories);
  }

  @override
  List<String> getSearchHistory() {
    return sharedPreferences.getStringList(AppConstants.taxiSearchHistory) ?? [];
  }

  @override
  Future<bool> clearSearchHistory() async {
    return sharedPreferences.setStringList(AppConstants.taxiSearchHistory, []);
  }

  @override
  Future<ResponseModel> add(dynamic a, {bool isProvider = false, int? id}) async {
    ResponseModel responseModel;
    Response response = await apiClient.postData('${AppConstants.addTaxiWishListUri}${isProvider ? 'provider_id=' : 'id='}$id', null, handleError: false);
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
    Response response = await apiClient.deleteData('${AppConstants.removeTaxiWishListUri}${isProvider ? 'provider_id=' : 'id='}$id', handleError: false);
    if (response.statusCode == 200) {
      responseModel = ResponseModel(true, response.body['message']);
    } else {
      responseModel = ResponseModel(false, response.statusText);
    }
    return responseModel;
  }

  // @override
  // Future add(value) {
  //   // TODO: implement add
  //   throw UnimplementedError();
  // }

  // @override
  // Future delete(int? id) {
  //   // TODO: implement delete
  //   throw UnimplementedError();
  // }

  @override
  Future get(String? id) {
    // TODO: implement get
    throw UnimplementedError();
  }

  @override
  Future getList({int? offset}) {
    // TODO: implement getList
    throw UnimplementedError();
  }

  @override
  Future update(Map<String, dynamic> body, int? id) {
    // TODO: implement update
    throw UnimplementedError();
  }

  
}