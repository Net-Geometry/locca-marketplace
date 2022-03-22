import 'package:sixam_mart/controller/category_controller.dart';
import 'package:sixam_mart/controller/coupon_controller.dart';
import 'package:sixam_mart/controller/location_controller.dart';
import 'package:sixam_mart/controller/order_controller.dart';
import 'package:sixam_mart/data/api/api_checker.dart';
import 'package:sixam_mart/data/model/response/category_model.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/data/model/response/store_model.dart';
import 'package:sixam_mart/data/model/response/review_model.dart';
import 'package:sixam_mart/data/repository/store_repo.dart';
import 'package:sixam_mart/helper/date_converter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart/view/screens/home/home_screen.dart';

class StoreController extends GetxController implements GetxService {
  final StoreRepo storeRepo;
  StoreController({@required this.storeRepo});

  List<Store> _storeList;
  List<Store> _popularStoreList;
  List<Store> _latestStoreList;
  List<Store> _featuredStoreList;
  Store _store;
  List<Item> _storeItemList;
  int _categoryIndex = 0;
  List<CategoryModel> _categoryList;
  bool _isLoading = false;
  int _pageSize;
  List<String> _offsetList = [];
  int _offset = 1;
  String _storeType = 'all';
  List<ReviewModel> _storeReviewList;
  bool _itemPaginate = false;
  int _itemPageSize;
  List<int> _itemOffsetList = [];
  int _itemOffset = 1;
  String _type = 'all';

  List<Store> get storeList => _storeList;
  List<Store> get popularStoreList => _popularStoreList;
  List<Store> get latestStoreList => _latestStoreList;
  List<Store> get featuredStoreList => _featuredStoreList;
  Store get store => _store;
  List<Item> get storeProducts => _storeItemList;
  int get categoryIndex => _categoryIndex;
  List<CategoryModel> get categoryList => _categoryList;
  bool get isLoading => _isLoading;
  int get popularPageSize => _pageSize;
  int get offset => _offset;
  String get storeType => _storeType;
  List<ReviewModel> get storeReviewList => _storeReviewList;
  bool get itemPaginate => _itemPaginate;
  int get itemPageSize => _itemPageSize;
  int get itemOffset => _itemOffset;
  String get type => _type;

  void setOffset(int offset) {
    _offset = offset;
  }

  Future<void> getStoreList(String offset, bool reload) async {
    if(offset == '1' || reload) {
      _offsetList = [];
      _offset = 1;
      if(reload) {
        _storeList = null;
      }
      update();
    }
    if (!_offsetList.contains(offset)) {
      _offsetList.add(offset);
      Response response = await storeRepo.getStoreList(offset, _storeType);
      if (response.statusCode == 200) {
        if (offset == '1') {
          _storeList = [];
        }
        _storeList.addAll(StoreModel.fromJson(response.body).stores);
        _pageSize = StoreModel.fromJson(response.body).totalSize;
        _isLoading = false;
        update();
      } else {
        ApiChecker.checkApi(response);
      }
    } else {
      if(isLoading) {
        _isLoading = false;
        update();
      }
    }
  }

  void setStoreType(String type) {
    _storeType = type;
    getStoreList('1', true);
  }

  Future<void> getPopularStoreList(bool reload, String type, bool notify) async {
    _type = type;
    if(reload){
      _popularStoreList = null;
    }
    if(notify) {
      update();
    }
    if(_popularStoreList == null || reload) {
      Response response = await storeRepo.getPopularStoreList(type);
      if (response.statusCode == 200) {
        _popularStoreList = [];
        response.body.forEach((store) => _popularStoreList.add(Store.fromJson(store)));
      } else {
        ApiChecker.checkApi(response);
      }
      update();
    }
  }

  Future<void> getLatestStoreList(bool reload, String type, bool notify) async {
    _type = type;
    if(reload){
      _latestStoreList = null;
    }
    if(notify) {
      update();
    }
    if(_latestStoreList == null || reload) {
      Response response = await storeRepo.getLatestStoreList(type);
      if (response.statusCode == 200) {
        _latestStoreList = [];
        response.body.forEach((store) => _latestStoreList.add(Store.fromJson(store)));
      } else {
        ApiChecker.checkApi(response);
      }
      update();
    }
  }

  Future<void> getFeaturedStoreList() async {
    Response response = await storeRepo.getFeaturedStoreList();
    if (response.statusCode == 200) {
      _featuredStoreList = [];
      response.body['stores'].forEach((store) => _featuredStoreList.add(Store.fromJson(store)));
    } else {
      ApiChecker.checkApi(response);
    }
    update();
  }

  void setCategoryList() {
    if(Get.find<CategoryController>().categoryList != null && _store != null) {
      _categoryList = [];
      _categoryList.add(CategoryModel(id: 0, name: 'all'.tr));
      Get.find<CategoryController>().categoryList.forEach((category) {
        if(_store.categoryIds.contains(category.id)) {
          _categoryList.add(category);
        }
      });
    }
  }

  void initCheckoutData(int storeID) {
    if(_store == null || _store.id != storeID || Get.find<OrderController>().distance == null) {
      Get.find<CouponController>().removeCouponData(false);
      Get.find<OrderController>().clearPrevData();
      Get.find<StoreController>().getStoreDetails(Store(id: storeID), false);
    }else {
      Get.find<OrderController>().initializeTimeSlot(_store);
    }
  }

  Future<Store> getStoreDetails(Store store, bool fromModule) async {
    _categoryIndex = 0;
    if(store.name != null) {
      _store = store;
    }else {
      _isLoading = true;
      _store = null;
      Response response = await storeRepo.getStoreDetails(store.id.toString());
      if (response.statusCode == 200) {
        _store = Store.fromJson(response.body);
        Get.find<OrderController>().initializeTimeSlot(_store);
        Get.find<OrderController>().getDistanceInKM(
          LatLng(
            double.parse(Get.find<LocationController>().getUserAddress().latitude),
            double.parse(Get.find<LocationController>().getUserAddress().longitude),
          ),
          LatLng(double.parse(_store.latitude), double.parse(_store.longitude)),
        );
        if(fromModule) {
          HomeScreen.loadData(true);
        }
      } else {
        ApiChecker.checkApi(response);
      }
      Get.find<OrderController>().setOrderType(
        _store != null ? _store.delivery ? 'delivery' : 'take_away' : 'delivery', notify: false,
      );

      _isLoading = false;
      update();
    }
    return _store;
  }

  Future<void> getStoreItemList(int storeID, int offset, String type, bool notify) async {
    _itemOffset = offset;
    if(offset == 1 || _storeItemList == null) {
      _type = type;
      _itemOffsetList = [];
      _storeItemList = null;
      _itemOffset = 1;
      if(notify) {
        update();
      }
    }
    if (!_itemOffsetList.contains(offset)) {
      _itemOffsetList.add(offset);
      Response response = await storeRepo.getStoreItemList(
        storeID, offset,
        (_store != null && _store.categoryIds.length > 0 && _categoryIndex != 0)
            ? _categoryList[_categoryIndex].id : 0, type,
      );
      if (response.statusCode == 200) {
        if (offset == 1) {
          _storeItemList = [];
        }
        _storeItemList.addAll(ItemModel.fromJson(response.body).products);
        _itemPageSize = ItemModel.fromJson(response.body).totalSize;
        _itemPaginate = false;
        update();
      } else {
        ApiChecker.checkApi(response);
      }
    } else {
      if(_itemPaginate) {
        _itemPaginate = false;
        update();
      }
    }
  }

  void showItemBottomLoader() {
    _itemPaginate = true;
    update();
  }

  void setItemOffset(int offset) {
    _itemOffset = offset;
  }

  void showBottomLoader() {
    _isLoading = true;
    update();
  }

  void setCategoryIndex(int index) {
    _categoryIndex = index;
    _storeItemList = null;
    getStoreItemList(_store.id, 1, Get.find<StoreController>().type, false);
    update();
  }

  Future<void> getStoreReviewList(String storeID) async {
    _storeReviewList = null;
    Response response = await storeRepo.getStoreReviewList(storeID);
    if (response.statusCode == 200) {
      _storeReviewList = [];
      response.body.forEach((review) => _storeReviewList.add(ReviewModel.fromJson(review)));
    } else {
      ApiChecker.checkApi(response);
    }
    update();
  }

  bool isStoreClosed(bool today, bool active, List<Schedules> schedules) {
    if(!active) {
      return true;
    }
    DateTime _date = DateTime.now();
    if(!today) {
      _date = _date.add(Duration(days: 1));
    }
    int _weekday = _date.weekday;
    if(_weekday == 7) {
      _weekday = 0;
    }
    for(int index=0; index<schedules.length; index++) {
      if(_weekday == schedules[index].day) {
        return false;
      }
    }
    return true;
  }

  bool isStoreOpenNow(bool active, List<Schedules> schedules) {
    if(isStoreClosed(true, active, schedules)) {
      return false;
    }
    int _weekday = DateTime.now().weekday;
    if(_weekday == 7) {
      _weekday = 0;
    }
    for(int index=0; index<schedules.length; index++) {
      if(_weekday == schedules[index].day
          && DateConverter.isAvailable(schedules[index].openingTime, schedules[index].closingTime)) {
        return true;
      }
    }
    return false;
  }

}