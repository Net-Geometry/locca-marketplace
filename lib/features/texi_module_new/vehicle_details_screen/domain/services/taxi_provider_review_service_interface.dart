import 'package:sixam_mart/features/texi_module_new/vehicle_details_screen/domain/models/taxi_provider_review_model.dart';

abstract class TaxiProviderReviewServiceInterface {
  Future<TaxiProviderReviewModel?> getTaxiProviderReviewDetails({int? offset, required int id});
}