import 'package:get/get.dart';
import 'package:sixam_mart/common/enums/data_source_enum.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/selected_cars_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/taxi_banner_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/taxi_coupon_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/top_rated_cars_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/vehicle_details_model.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/services/taxi_home_service_interface.dart';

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
      _selectedCarsModel = null;
      update();
    }
    if(name != null && name.isNotEmpty) {
      if (!_searchHistoryList.contains(name)) {
        _searchHistoryList.insert(0, name);
      }
      taxiHomeServiceInterface.saveSearchHistory(_searchHistoryList);
    }
    SelectedCarsModel? carsModel;
    carsModel = await taxiHomeServiceInterface.getSelectedCars(name: name, offset: offset);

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

}