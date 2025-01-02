import 'package:sixam_mart/features/texi_module_new/home/domain/models/selected_cars_model.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/models/taxi_vendor_model.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/models/vendor_vehicle_category_model.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/models/vendor_vehicles_model.dart';
import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class TaxiVendorRepositoryInterface implements RepositoryInterface {
  Future<TaxiVendorModel?> getTaxiVendorDetails({required int id});
  Future<VendorVehiclesModel?> getVendorVehicleList({required int offset, required int providerId, int? categoryId, String? searchName});
  Future<VendorVehicleCategoryModel?> getVendorVehicleCategoryList();
  // Future<SelectedCarsModel?> getVehicleSearchItemList({required int offset, String? searchText, required int? providerId});
}