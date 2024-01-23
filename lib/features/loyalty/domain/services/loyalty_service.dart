
import 'package:sixam_mart/features/loyalty/domain/repositories/loyalty_repository_interface.dart';
import 'package:sixam_mart/features/loyalty/domain/services/loyalty_service_interface.dart';

class LoyaltyService implements LoyaltyServiceInterface {
final LoyaltyRepositoryInterface loyaltyRepositoryInterface;
LoyaltyService({required this.loyaltyRepositoryInterface});



}