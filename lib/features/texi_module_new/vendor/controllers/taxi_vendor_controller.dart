import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/selected_cars_model.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/models/taxi_vendor_model.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/models/vendor_vehicle_category_model.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/models/vendor_vehicles_model.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/services/taxi_vendor_service_interface.dart';

class TaxiVendorController extends GetxController implements GetxService {
  final TaxiVendorServiceInterface taxiVendorServiceInterface;

  TaxiVendorController({required this.taxiVendorServiceInterface});

  TaxiVendorModel? _taxiVendor;
  TaxiVendorModel? get taxiVendor => _taxiVendor;

  VendorVehiclesModel? _taxiVendorVehicleList;
  VendorVehiclesModel? get taxiVendorVehicleList => _taxiVendorVehicleList;

  VendorVehicleCategoryModel? _vendorVehicleCategoryList;
  VendorVehicleCategoryModel? get vendorVehicleCategoryList => _vendorVehicleCategoryList;

  List<VehiclesCategory>? _categories;
  List<VehiclesCategory>? get categories => _categories;

  int? _categoryId;
  int? get categoryId => _categoryId;

  // List<Vehicles>? _filteredVehicles;
  // List<Vehicles>? get filteredVehicles => _filteredVehicles;
  //
  // bool _isSearching = false;
  // bool get isSearching => _isSearching;
  //
  // String _searchText = '';
  // String get searchText => _searchText;
  //
  // SelectedCarsModel? _vehicleSearchItemModel;
  // SelectedCarsModel? get vehicleSearchItemModel => _vehicleSearchItemModel;
  //
  // String _type = 'all';
  // String get type => _type;
  //
  // String _searchType = 'all';
  // String get searchType => _searchType;

  void setCategoryId(int? id, {bool canUpdate = true}) {
    _categoryId = id;
    if(canUpdate) {
      update();
    }
  }

  Future<void> getTaxiVendorDetails(int vendorId) async {
    _taxiVendor = null;
    _taxiVendor = await taxiVendorServiceInterface.getTaxiVendorDetails(id: vendorId);
    update();
  }

  Future<void> getVendorVehicleList({required int offset, required int vendorId, /*int? categoryId,*/ String? searchName, bool canUpdate = true}) async {
    _taxiVendorVehicleList = null;
    if(canUpdate) {
      update();
    }
    VendorVehiclesModel? vendorVehiclesModel = await taxiVendorServiceInterface.getVendorVehicleList(offset: offset, providerId: vendorId, categoryId: _categoryId, searchName:searchName);
    if (vendorVehiclesModel != null) {
      if (offset == 1) {
        _taxiVendorVehicleList = vendorVehiclesModel;
      } else {
        _taxiVendorVehicleList!.totalSize = vendorVehiclesModel.totalSize;
        _taxiVendorVehicleList!.offset = vendorVehiclesModel.offset;
        _taxiVendorVehicleList!.vehicles!.addAll(vendorVehiclesModel.vehicles!);
      }
    }
    update();
  }

  Future<void> getVendorVehicleCategoryList() async {
    VendorVehicleCategoryModel? vendorVehicleCategoryModel = await taxiVendorServiceInterface.getVendorVehicleCategoryList();
    if(vendorVehicleCategoryModel != null) {
      _vendorVehicleCategoryList = vendorVehicleCategoryModel;
      _categories = [];
      _categories!.add(VehiclesCategory(id: -1, name: 'all'.tr));
      _categories!.addAll(vendorVehicleCategoryModel.vehicles!);
    }
    update();
  }

  // Future<void> getVehicleSearchItemList({required String searchText, required int offset, required int? vendorId}) async {
  //   if(searchText.isEmpty) {
  //     showCustomSnackBar('write_vehicle_name'.tr);
  //   }else {
  //     _isSearching = true;
  //     _searchText = searchText;
  //     if(offset == 1 || _vehicleSearchItemModel == null) {
  //       _vehicleSearchItemModel = null;
  //       update();
  //     }
  //     SelectedCarsModel? vehicleSearchItemModel = await taxiVendorServiceInterface.getVehicleSearchItemList(offset: offset, searchText: searchText, providerId: vendorId);
  //
  //     if (vehicleSearchItemModel != null) {
  //       if (offset == 1) {
  //         _vehicleSearchItemModel = vehicleSearchItemModel;
  //       }else {
  //         _vehicleSearchItemModel!.vehicles!.addAll(vehicleSearchItemModel.vehicles!);
  //         _vehicleSearchItemModel!.totalSize = vehicleSearchItemModel.totalSize;
  //         _vehicleSearchItemModel!.offset = vehicleSearchItemModel.offset;
  //       }
  //     }
  //     update();
  //   }
  // }

}