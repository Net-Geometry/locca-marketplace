import 'package:get/get_connect/http/src/response/response.dart';
import 'package:sixam_mart/common/models/response_model.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/address/domain/repositories/address_repository.dart';
import 'package:sixam_mart/features/address/domain/repositories/address_repository_interface.dart';
import 'package:sixam_mart/features/address/domain/services/address_service_interface.dart';

class AddressService implements AddressServiceInterface{
  final AddressRepositoryInterface addressRepoInterface;
  final AddressRepository addressRepo;
  AddressService({required this.addressRepoInterface, required this.addressRepo,});

  @override
  Future<List<AddressModel>?> getAllAddress() async {
    return await addressRepoInterface.getList();
  }


  @override
  Future<ResponseModel> removeAddressByID(int? id) async {
    return await addressRepoInterface.delete(id);
  }

  @override
  Future<ResponseModel> addAddress(AddressModel addressModel) async {
    return await addressRepoInterface.add(addressModel);
  }

  @override
  Future<ResponseModel> updateAddress(AddressModel addressModel, int? addressId) async {
    return await addressRepoInterface.update(addressModel.toJson(), addressId);
  }


  @override
  Future<Response> getEzParcelCountryList() async {
    Response response = await addressRepo.getEzParcelCountryList();
    return response;
  }

  @override
  Future<Response> getEzParcelStateList({required String country}) async {
    Response response = await addressRepo.getEzParcelStateList(country: country);
    return response;
  }
  
  

}