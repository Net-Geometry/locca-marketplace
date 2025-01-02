import 'package:get/get.dart';
import 'package:sixam_mart/common/enums/data_source_enum.dart';
import 'package:sixam_mart/common/models/response_model.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/selected_cars_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/taxi_banner_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/taxi_coupon_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/top_rated_cars_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/vehicle_category_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/vehicle_details_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/services/taxi_home_service_interface.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/models/taxi_vendor_model.dart';

class TaxiHomeController extends GetxController implements GetxService {
  final TaxiHomeServiceInterface taxiHomeServiceInterface;

  TaxiHomeController({required this.taxiHomeServiceInterface});

  TopRatedCarsModel? _topRatedCarsModel;
  TopRatedCarsModel? get topRatedCarsModel => _topRatedCarsModel;

  TaxiBannerModel? _taxiBannerModel;
  TaxiBannerModel? get taxiBannerModel => _taxiBannerModel;

  List<TaxiCouponModel>? _taxiCouponList;
  List<TaxiCouponModel>? get taxiCouponList => _taxiCouponList;

  VehicleModel? _vehicleDetailsModel;
  VehicleModel? get vehicleDetailsModel => _vehicleDetailsModel;

  SelectedCarsModel? _selectedCarsModel;
  SelectedCarsModel? get selectedCarsModel => _selectedCarsModel;

  List<String> _searchHistoryList = [];
  List<String> get searchHistoryList => _searchHistoryList;

  VehicleCategoryModel? _vehicleCategoryModel;
  VehicleCategoryModel? get vehicleCategoryModel => _vehicleCategoryModel;

  String? _tripType = 'hourly';
  String? get tripType => _tripType;

  double _minPrice = 0;
  double get minPrice => _minPrice;

  double _maxPrice = 1000;
  double get maxPrice => _maxPrice;

  List<int> _brandIds = [];
  List<int> get brandIds => _brandIds;

  List<int> _selectedSeatingCapacity = [];
  List<int> get selectedSeatingCapacity => _selectedSeatingCapacity;

  List<int> _selectedCategoryIds = [];
  List<int> get selectedCategoryIds => _selectedCategoryIds;

  bool _airCondition = false;
  bool get airCondition => _airCondition;

  bool _nonAirCondition = false;
  bool get nonAirCondition => _nonAirCondition;

  List<VehicleModel?>? _wishVehicleList;
  List<VehicleModel?>? get wishVehicleList => _wishVehicleList;

  List<int?> _wishVehicleIdList = [];
  List<int?> get wishVehicleIdList => _wishVehicleIdList;

  List<TaxiVendorModel?>? _wishProviderList;
  List<TaxiVendorModel?>? get wishProviderList => _wishProviderList;

  List<int?> _wishProviderIdList = [];
  List<int?> get wishProviderIdList => _wishProviderIdList;

  bool _isRemoving = false;
  bool get isRemoving => _isRemoving;

  void initFilterSetup() {
    _tripType = 'hourly';
    _minPrice = 0;
    _brandIds = [];
    _selectedSeatingCapacity = [];
    _selectedCategoryIds = [];
    _airCondition = false;
    _nonAirCondition = false;
  }

  Future<void> getTopRatedCarList(int offset, bool reload, {DataSourceEnum source = DataSourceEnum.local}) async {
    if(reload) {
      _topRatedCarsModel = null;
      update();
    }
    TopRatedCarsModel? carsModel;
    if(source == DataSourceEnum.local && offset == 1) {
      carsModel = await taxiHomeServiceInterface.getTopRatedCarList(offset, source: DataSourceEnum.local);
      _prepareStoreModel(carsModel, offset);
      getTopRatedCarList(offset, false, source: DataSourceEnum.client);
    } else {
      carsModel = await taxiHomeServiceInterface.getTopRatedCarList(offset, source: DataSourceEnum.client);
      _prepareStoreModel(carsModel, offset);
    }
  }

  _prepareStoreModel(TopRatedCarsModel? carsModel, int offset) {
    if (carsModel != null) {
      if (offset == 1) {
        _topRatedCarsModel = carsModel;
      }else {
        _topRatedCarsModel!.totalSize = carsModel.totalSize;
        _topRatedCarsModel!.offset = carsModel.offset;
        _topRatedCarsModel!.vehicles!.addAll(carsModel.vehicles!);
      }
      update();
    }
  }

  Future<void> getTaxiBannerList(bool reload, {DataSourceEnum source = DataSourceEnum.local}) async {
    if(reload) {
      _taxiBannerModel = null;
      update();
    }
    if(source == DataSourceEnum.local) {
      _taxiBannerModel = await taxiHomeServiceInterface.getTaxiBannerList(source: DataSourceEnum.local);
      update();
      getTaxiBannerList(false, source: DataSourceEnum.client);
    } else {
      _taxiBannerModel = await taxiHomeServiceInterface.getTaxiBannerList(source: DataSourceEnum.client);
      update();
    }
  }

  Future<void> getTaxiCouponList(bool reload, {DataSourceEnum source = DataSourceEnum.local}) async {
    if(reload) {
      _taxiCouponList = null;
      update();
    }
    if(source == DataSourceEnum.local) {
      _taxiCouponList = await taxiHomeServiceInterface.getTaxiCouponList(source: DataSourceEnum.local);
      update();
      getTaxiBannerList(false, source: DataSourceEnum.client);
    } else {
      _taxiCouponList = await taxiHomeServiceInterface.getTaxiCouponList(source: DataSourceEnum.client);
      update();
    }
  }

  Future<void> getVehicleDetails(int vehicleId) async {
    _vehicleDetailsModel = null;
    _vehicleDetailsModel = await taxiHomeServiceInterface.getVehicleDetails(id: vehicleId);
    update();
  }

  Future<void> getSelectedCars({String? name, required int offset, bool reload = false}) async {
    _selectedCarsModel = null;
    if(reload) {
      update();
    }
    if(name != null && name.isNotEmpty) {
      if (!_searchHistoryList.contains(name)) {
        _searchHistoryList.insert(0, name);
      }
      taxiHomeServiceInterface.saveSearchHistory(_searchHistoryList);
    }
    _tripType = Get.find<TaxiLocationController>().tripType;

    SelectedCarsModel? carsModel;
    carsModel = await taxiHomeServiceInterface.getSelectedCars(
      name: name, offset: offset, tripType: _tripType, minPrice: _minPrice, maxPrice: _maxPrice,
      brandIds: _brandIds, seatingCapacity: _selectedSeatingCapacity, airCondition: _airCondition, nonAirCondition: _nonAirCondition, categoryIds: _selectedCategoryIds,
    );

    if (carsModel != null) {
      if (offset == 1) {
        _selectedCarsModel = carsModel;
      } else {
        _selectedCarsModel!.totalSize = carsModel.totalSize;
        _selectedCarsModel!.offset = carsModel.offset;
        _selectedCarsModel!.vehicles!.addAll(carsModel.vehicles!);
      }
    }
    update();
  }

  Future<List<String>?> getSearchSuggestions(String searchText) async {
    List<String>? vehicles = <String>[];
    vehicles = await taxiHomeServiceInterface.getSearchSuggestions(name: searchText);
    return vehicles;
  }

  void getSearchHistoryList() {
    _searchHistoryList = [];
    _searchHistoryList.addAll(taxiHomeServiceInterface.getSearchHistory());
  }

  void removeSearchHistory(int index) {
    _searchHistoryList.removeAt(index);
    taxiHomeServiceInterface.saveSearchHistory(_searchHistoryList);
    update();
  }

  void clearSearchHistory() async {
    taxiHomeServiceInterface.clearSearchHistory();
    _searchHistoryList = [];
    update();
  }

  //Filter

  Future<void> getVehicleCategoryList() async {
    VehicleCategoryModel? categoryModel;
    categoryModel = await taxiHomeServiceInterface.getVehicleCategories(offset: 1);
    if(categoryModel != null) {
      _vehicleCategoryModel = categoryModel;
    }
    update();
  }

  void selectTripFilter(String type) {
    _tripType = type;
    update();
  }

  void setMinAndMaxPrice(double lower, double upper) {
    _minPrice = lower;
    _maxPrice = upper;
    update();
  }

  void addBrand(int id, {bool isRemove = false}) {
    if(isRemove) {
      _brandIds.removeWhere((i)=> (i==id));
    } else {
      _brandIds.add(id);
    }
    update();
  }

  void addOrRemoveSeatingCapacity(int count) {
    if(_selectedSeatingCapacity.contains(count)) {
      _selectedSeatingCapacity.removeWhere((i)=> (i==count));
    } else {
      _selectedSeatingCapacity.add(count);
    }
    update();
  }

  void addOrRemoveCategory(int id) {
    if(_selectedCategoryIds.contains(id)) {
      _selectedCategoryIds.removeWhere((i)=> (i==id));
    } else {
      _selectedCategoryIds.add(id);
    }
    update();
  }

  void toggleAirCondition() {
    _airCondition = !_airCondition;
    update();
  }

  void toggleNonAirCondition() {
    _nonAirCondition = !_nonAirCondition;
    update();
  }

  void addToFavouriteList(VehicleModel? vehicle, int? providerId, bool isProvider, {bool getXSnackBar = false}) async {
    _isRemoving = true;
    update();
    if(isProvider) {
      _wishProviderList ??= [];
      _wishProviderIdList.add(providerId);
      _wishProviderList!.add(TaxiVendorModel());
    }else{
      _wishVehicleList ??= [];
      _wishVehicleList!.add(vehicle);
      _wishVehicleIdList.add(vehicle!.id);
    }
   ResponseModel responseModel = await taxiHomeServiceInterface.addVehicleFavouriteList(isProvider? providerId : vehicle!.id, isProvider);
    if (responseModel.isSuccess) {
      showCustomSnackBar(responseModel.message, isError: false, getXSnackBar: getXSnackBar);
    } else {
      if(isProvider) {
        for (var providerId in _wishProviderIdList) {
          if (providerId == providerId) {
            _wishProviderIdList.removeAt(_wishProviderIdList.indexOf(providerId));
          }
        }
      }else{
        for (var id in _wishVehicleIdList) {
          if(id == vehicle!.id){
            _wishVehicleIdList.removeAt(_wishVehicleIdList.indexOf(id));
          }
        }
      }
      showCustomSnackBar(responseModel.message, isError: true, getXSnackBar: getXSnackBar);
    }
    _isRemoving = false;
    update();
  }

  void removeFromFavouriteList(int? id, bool isProvider, {bool getXSnackBar = false}) async {
    _isRemoving = true;
    update();

    int idIndex = -1;
    int? providerId, vehicleId;
    TaxiVendorModel? provider;
    VehicleModel? vehicle;
    if(isProvider) {
      idIndex = _wishProviderIdList.indexOf(id);
      if(idIndex != -1) {
        providerId = id;
        _wishProviderIdList.removeAt(idIndex);
        provider = _wishProviderList![idIndex];
        _wishProviderList!.removeAt(idIndex);
      }
    }else {
      idIndex = _wishVehicleIdList.indexOf(id);
      if(idIndex != -1) {
        vehicleId = id;
        _wishVehicleIdList.removeAt(idIndex);
        vehicle = _wishVehicleList![idIndex];
        _wishVehicleList!.removeAt(idIndex);
      }
    }
    ResponseModel responseModel = await taxiHomeServiceInterface.removeVehicleFavouriteList(id, isProvider);
    if (responseModel.isSuccess) {
      showCustomSnackBar(responseModel.message, isError: false, getXSnackBar: getXSnackBar);
    }
    else {
      showCustomSnackBar(responseModel.message, isError: true, getXSnackBar: getXSnackBar);
      if(isProvider) {
        _wishProviderIdList.add(providerId);
        _wishProviderList!.add(provider);
      }else {
        _wishVehicleIdList.add(vehicleId);
        _wishVehicleList!.add(vehicle);
      }
    }
    _isRemoving = false;
    update();
  }

}