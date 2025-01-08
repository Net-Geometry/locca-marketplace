import 'package:get/get.dart';
import 'package:sixam_mart/api/api_client.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/selected_cars_model.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/models/taxi_vendor_model.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/models/vendor_vehicle_category_model.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/models/vendor_vehicles_model.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/repositories/taxi_vendor_repository_interface.dart';
import 'package:sixam_mart/util/app_constants.dart';

class TaxiVendorRepository implements TaxiVendorRepositoryInterface {
  final ApiClient apiClient;

  TaxiVendorRepository({required this.apiClient});

  @override
  Future<TaxiVendorModel?> getTaxiVendorDetails({required int id}) async{
    TaxiVendorModel? taxiVendorModel;
    Response response = await apiClient.getData('${AppConstants.getVendorDetailsUri}/$id');
    print('======================vendorrr======> ${response.body}');
    if (response.statusCode == 200) {
      taxiVendorModel = TaxiVendorModel.fromJson(response.body);
    }
    return taxiVendorModel;
  }

  @override
  Future<VendorVehiclesModel?> getVendorVehicleList({required int offset, required int providerId, int? categoryId, String? searchName}) async{
    VendorVehiclesModel? vendorVehiclesModel;

    Response response = await apiClient.getData('${AppConstants.getVendorVehicleListUri}?offset=$offset&limit=25&provider_id=$providerId${(categoryId == -1 || categoryId == null) ? '' : '&category_ids=[$categoryId]'}&name=${searchName??''}');
    print('======================vendorVehicles======> ${response.body}');
    if (response.statusCode == 200) {
      vendorVehiclesModel = VendorVehiclesModel.fromJson(response.body);
    }
    return vendorVehiclesModel;
  }

  @override
  Future<VendorVehicleCategoryModel?> getVendorVehicleCategoryList() async{
    VendorVehicleCategoryModel? vendorVehicleCategoryModel;

    Response response = await apiClient.getData(AppConstants.getVendorVehicleCategoryListUri);
    print('======================vendorVehiclesCategory======> ${response.body}');
    if (response.statusCode == 200) {
      vendorVehicleCategoryModel = VendorVehicleCategoryModel.fromJson(response.body);
    }
    return vendorVehicleCategoryModel;
  }

  // @override
  // Future<SelectedCarsModel?> getVehicleSearchItemList({required int offset, String? searchText, int? providerId}) async{
  //   SelectedCarsModel? selectedVendorVehicleModel;
  //
  //   Response response = await apiClient.getData('${AppConstants.getSelectVehiclesUri}?name=$searchText&provider_id=$providerId&offset=$offset&limit=10');
  //   if (response.statusCode == 200) {
  //     selectedVendorVehicleModel = SelectedCarsModel.fromJson(response.body);
  //   }
  //   return selectedVendorVehicleModel;
  // }

  @override
  Future add(value) {
    // TODO: implement add
    throw UnimplementedError();
  }

  @override
  Future delete(int? id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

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