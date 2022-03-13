import 'package:sixam_mart/data/api/api_checker.dart';
import 'package:sixam_mart/data/api/api_client.dart';
import 'package:sixam_mart/data/model/response/category_model.dart';
import 'package:sixam_mart/data/model/response/config_model.dart';
import 'package:sixam_mart/data/repository/splash_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashController extends GetxController implements GetxService {
  final SplashRepo splashRepo;
  SplashController({@required this.splashRepo});

  ConfigModel _configModel;
  bool _firstTimeConnectionCheck = true;
  bool _hasConnection = true;
  int _storeCategoryID;
  String _storeType;
  List<CategoryModel> _storeCategoryList;
  Map<String, dynamic> _data = Map();

  ConfigModel get configModel => _configModel;
  DateTime get currentTime => DateTime.now();
  bool get firstTimeConnectionCheck => _firstTimeConnectionCheck;
  bool get hasConnection => _hasConnection;
  int get storeCategoryID => _storeCategoryID;
  String get storeType => _storeType;
  List<CategoryModel> get storeCategoryList => _storeCategoryList;

  Future<bool> getConfigData() async {
    _hasConnection = true;
    Response response = await splashRepo.getConfigData();
    bool _isSuccess = false;
    if(response.statusCode == 200) {
      _data = response.body;
      _configModel = ConfigModel.fromJson(response.body);
      _isSuccess = true;
    }else {
      ApiChecker.checkApi(response);
      if(response.statusText == ApiClient.noInternetMessage) {
        _hasConnection = false;
      }
      _isSuccess = false;
    }
    update();
    return _isSuccess;
  }

  Future<bool> initSharedData() {
    return splashRepo.initSharedData();
  }

  bool showIntro() {
    return splashRepo.showIntro();
  }

  void disableIntro() {
    splashRepo.disableIntro();
  }

  void setFirstTimeConnectionCheck(bool isChecked) {
    _firstTimeConnectionCheck = isChecked;
  }

  Future<void> setStoreCategory(int storeCategoryID, String storeType) async {
    _storeCategoryID = storeCategoryID;
    _storeType = storeType;
    _configModel.moduleConfig.module = Module.fromJson(_data['module_config'][storeType]);
    update();
  }

  Future<void> getStoreCategoryList() async {
    // Response response = await splashRepo.getStoreCategories();
    // if (response.statusCode == 200) {
    //   _storeCategoryList = [];
    //   response.body.forEach((storeCategory) => _storeCategoryList.add(CategoryModel.fromJson(storeCategory)));
    // } else {
    //   ApiChecker.checkApi(response);
    // }
    //response.body.forEach((storeCategory) => _storeCategoryList.add(CategoryModel.fromJson(storeCategory)));
    _storeCategoryList = [];
    _storeCategoryList.add(CategoryModel(id: 1, name: 'Grocery', storesCount: 1, image: 'abc', storesType: 'grocery'));
    _storeCategoryList.add(CategoryModel(id: 1, name: 'Food', storesCount: 1, image: 'abc', storesType: 'food'));
    _storeCategoryList.add(CategoryModel(id: 1, name: 'Ecommerce', storesCount: 1, image: 'abc', storesType: 'ecommerce'));
    _storeCategoryList.add(CategoryModel(id: 1, name: 'Pharmacy', storesCount: 1, image: 'abc', storesType: 'pharmacy'));
    update();
  }

}
