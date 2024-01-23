
import 'package:sixam_mart/features/interest/domain/repositories/interest_repository_interface.dart';
import 'package:sixam_mart/features/interest/domain/services/interest_service_interface.dart';

class InterestService implements InterestServiceInterface {
  final InterestRepositoryInterface interestRepositoryInterface;
  InterestService({required this.interestRepositoryInterface});

}