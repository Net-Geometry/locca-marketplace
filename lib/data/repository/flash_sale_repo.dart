import 'package:get/get.dart';
import 'package:sixam_mart/data/api/api_client.dart';
import 'package:sixam_mart/util/app_constants.dart';

class FlashSaleRepo extends GetxService {
  final ApiClient apiClient;

  FlashSaleRepo({required this.apiClient});

  Future<Response> getFlashSale() async {
    return await apiClient.getData(AppConstants.flashSaleUri);
  }
}