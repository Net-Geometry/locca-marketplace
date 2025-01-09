import 'package:sixam_mart/features/texi_module_new/vehicle_details_screen/domain/models/taxi_provider_review_model.dart';
import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class TaxiProviderReviewRepositoryInterface extends RepositoryInterface {
  Future<TaxiProviderReviewModel?> getTaxiProviderReviewDetails({int? offset, required int id});
}