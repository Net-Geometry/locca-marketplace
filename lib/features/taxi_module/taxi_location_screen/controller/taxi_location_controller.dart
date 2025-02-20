import 'package:get/get.dart';
import 'package:sixam_mart/features/taxi_module/taxi_location_screen/domain/services/taxi_location_service_interface.dart';

class TaxiLocationController extends GetxController implements GetxService {
  final TaxiLocationServiceInterface taxiLocationServiceInterface;

  TaxiLocationController({required this.taxiLocationServiceInterface});

}