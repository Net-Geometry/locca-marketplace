
import 'package:get/get.dart';
import 'package:sixam_mart/api/api_client.dart';
import 'package:sixam_mart/features/texi_module_new/vehicle_details_screen/domain/models/taxi_provider_review_model.dart';
import 'package:sixam_mart/features/texi_module_new/vehicle_details_screen/domain/repositories/taxi_provider_review_repository_interface.dart';
import 'package:sixam_mart/util/app_constants.dart';

class TaxiProviderReviewRepository implements TaxiProviderReviewRepositoryInterface {
  final ApiClient apiClient;

  TaxiProviderReviewRepository({required this.apiClient});

  @override
  Future<TaxiProviderReviewModel?> getTaxiProviderReviewDetails({int? offset, required int id}) async{
    TaxiProviderReviewModel? providerReviewDetails;
    Response response = await apiClient.getData('${AppConstants.getTaxiProviderReviewUri}/$id');
    if (response.statusCode == 200) {
      providerReviewDetails = TaxiProviderReviewModel.fromJson(response.body);
    }
    return providerReviewDetails;
  }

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
  Future update(Map<String, dynamic> body, int? id) {
    // TODO: implement update
    throw UnimplementedError();
  }

  @override
  Future getList({int? offset}) {
    // TODO: implement getList
    throw UnimplementedError();
  }


}