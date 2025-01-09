import 'package:sixam_mart/features/texi_module_new/vehicle_details_screen/domain/models/taxi_provider_review_model.dart';
import 'package:sixam_mart/features/texi_module_new/vehicle_details_screen/domain/repositories/taxi_provider_review_repository_interface.dart';
import 'package:sixam_mart/features/texi_module_new/vehicle_details_screen/domain/services/taxi_provider_review_service_interface.dart';

class TaxiProviderReviewService implements TaxiProviderReviewServiceInterface {
  final TaxiProviderReviewRepositoryInterface taxiProviderReviewRepositoryInterface;

  TaxiProviderReviewService({required this.taxiProviderReviewRepositoryInterface});

  @override
  Future<TaxiProviderReviewModel?> getTaxiProviderReviewDetails({int? offset, required int id}) async{
    return await taxiProviderReviewRepositoryInterface.getTaxiProviderReviewDetails(id: id);
  }
}