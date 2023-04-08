import 'dart:convert';

import 'package:sixam_mart/data/api/api_client.dart';
import 'package:sixam_mart/data/model/response/address_model.dart';
import 'package:sixam_mart/data/model/response/module_model.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sixam_mart/util/html_type.dart';

class SplashRepo {
  ApiClient apiClient;
  final SharedPreferences sharedPreferences;
  SplashRepo({required this.sharedPreferences, required this.apiClient});

  Future<Response> getConfigData() async {
    return await apiClient.getData(AppConstants.CONFIG_URI);
  }

  Future<ModuleModel?> initSharedData() async {
    if(!sharedPreferences.containsKey(AppConstants.THEME)) {
      sharedPreferences.setBool(AppConstants.THEME, false);
    }
    if(!sharedPreferences.containsKey(AppConstants.COUNTRY_CODE)) {
      sharedPreferences.setString(AppConstants.COUNTRY_CODE, AppConstants.languages[0].countryCode!);
    }
    if(!sharedPreferences.containsKey(AppConstants.LANGUAGE_CODE)) {
      sharedPreferences.setString(AppConstants.LANGUAGE_CODE, AppConstants.languages[0].languageCode!);
    }
    if(!sharedPreferences.containsKey(AppConstants.CART_LIST)) {
      sharedPreferences.setStringList(AppConstants.CART_LIST, []);
    }
    if(!sharedPreferences.containsKey(AppConstants.SEARCH_HISTORY)) {
      sharedPreferences.setStringList(AppConstants.SEARCH_HISTORY, []);
    }
    if(!sharedPreferences.containsKey(AppConstants.NOTIFICATION)) {
      sharedPreferences.setBool(AppConstants.NOTIFICATION, true);
    }
    if(!sharedPreferences.containsKey(AppConstants.INTRO)) {
      sharedPreferences.setBool(AppConstants.INTRO, true);
    }
    if(!sharedPreferences.containsKey(AppConstants.NOTIFICATION_COUNT)) {
      sharedPreferences.setInt(AppConstants.NOTIFICATION_COUNT, 0);
    }
    ModuleModel? module;
    if(sharedPreferences.containsKey(AppConstants.MODULE_ID)) {
      try {
        module = ModuleModel.fromJson(jsonDecode(sharedPreferences.getString(AppConstants.MODULE_ID)!));
      }catch(e) {}
    }
    return module;
  }

  void disableIntro() {
    sharedPreferences.setBool(AppConstants.INTRO, false);
  }

  bool? showIntro() {
    return sharedPreferences.getBool(AppConstants.INTRO);
  }

  Future<void> setStoreCategory(int storeCategoryID) async {
    AddressModel? addressModel;
    try {
      addressModel = AddressModel.fromJson(jsonDecode(sharedPreferences.getString(AppConstants.USER_ADDRESS)!));
    }catch(e) {}
    apiClient.updateHeader(
      sharedPreferences.getString(AppConstants.TOKEN), addressModel?.zoneIds,
      addressModel?.areaIds, sharedPreferences.getString(AppConstants.LANGUAGE_CODE),
      storeCategoryID, addressModel?.latitude, addressModel?.longitude,
    );
  }

  Future<Response> getModules({Map<String, String>? headers}) async {
    return await apiClient.getData(AppConstants.MODULES_URI, headers: headers);
  }

  Future<void> setModule(ModuleModel? module) async {
    AddressModel? addressModel;
    try {
      addressModel = AddressModel.fromJson(jsonDecode(sharedPreferences.getString(AppConstants.USER_ADDRESS)!));
    }catch(e) {}
    apiClient.updateHeader(
      sharedPreferences.getString(AppConstants.TOKEN), addressModel?.zoneIds, addressModel?.areaIds,
      sharedPreferences.getString(AppConstants.LANGUAGE_CODE), module?.id,
        addressModel?.latitude, addressModel?.longitude
    );
    if(module != null) {
      await sharedPreferences.setString(AppConstants.MODULE_ID, jsonEncode(module.toJson()));
    }else {
      await sharedPreferences.remove(AppConstants.MODULE_ID);
    }
  }

  Future<void> setCacheModule(ModuleModel? module) async {
    if(module != null) {
      await sharedPreferences.setString(AppConstants.CACHE_MODULE_ID, jsonEncode(module.toJson()));
    }else {
      await sharedPreferences.remove(AppConstants.CACHE_MODULE_ID);
    }
  }

  ModuleModel? getCacheModule() {
    ModuleModel? module;
    if(sharedPreferences.containsKey(AppConstants.CACHE_MODULE_ID)) {
      try {
        module = ModuleModel.fromJson(jsonDecode(sharedPreferences.getString(AppConstants.CACHE_MODULE_ID)!));
      }catch(e) {}
    }
    return module;
  }

  ModuleModel? getModule() {
    ModuleModel? module;
    if(sharedPreferences.containsKey(AppConstants.MODULE_ID)) {
      try {
        module = ModuleModel.fromJson(jsonDecode(sharedPreferences.getString(AppConstants.MODULE_ID)!));
      }catch(e) {}
    }
    return module;
  }

  Future<Response> getHtmlText(HtmlType htmlType) async {
    return await apiClient.getData(
      htmlType == HtmlType.TERMS_AND_CONDITION ? AppConstants.TERMS_AND_CONDITIONS_URI
        : htmlType == HtmlType.PRIVACY_POLICY ? AppConstants.PRIVACY_POLICY_URI : htmlType == HtmlType.ABOUT_US
          ? AppConstants.ABOUT_US_URI : htmlType == HtmlType.SHIPPING_POLICY ? AppConstants.SHIPPING_POLICY_URI
          : htmlType == HtmlType.CANCELATION ? AppConstants.CANCELATION_URI : AppConstants.REFUND_URI,
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'Accept': 'application/json',
        AppConstants.MODULE_ID: ''
      },
    );
  }

  Future<Response> subscribeEmail(String email) async {
    return await apiClient.postData(AppConstants.SUBSCRIPTION_URI, {'email': email});
  }

}
