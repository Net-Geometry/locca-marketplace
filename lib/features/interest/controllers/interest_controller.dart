import 'package:get/get.dart';
import 'package:sixam_mart/features/interest/domain/services/interest_service_interface.dart';

class InterestController extends GetxController implements GetxService {
  final InterestServiceInterface interestServiceInterface;

  InterestController({required this.interestServiceInterface});

}