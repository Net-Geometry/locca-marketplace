import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/vehicle_details_screen/domain/models/taxi_provider_review_model.dart';
import 'package:sixam_mart/features/texi_module_new/vehicle_details_screen/domain/services/taxi_provider_review_service_interface.dart';

class TaxiProviderReviewController extends GetxController implements GetxService {
  final TaxiProviderReviewServiceInterface taxiProviderReviewServiceInterface;

  TaxiProviderReviewController({required this.taxiProviderReviewServiceInterface});

  TaxiProviderReviewModel? _providerReviewDetails;
  TaxiProviderReviewModel? get providerReviewDetails => _providerReviewDetails;

  List<Reviews>? _providerReviewList;
  List<Reviews>? get providerReviewList => _providerReviewList;

  Future<void> getTaxiProviderReviewDetails(int providerId) async {
    _providerReviewDetails = null;
    _providerReviewDetails = await taxiProviderReviewServiceInterface.getTaxiProviderReviewDetails(id: providerId);
    update();
    _providerReviewList = _providerReviewDetails!.reviews;
  }



}