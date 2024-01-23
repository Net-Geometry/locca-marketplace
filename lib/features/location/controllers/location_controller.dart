import 'package:get/get.dart';
import 'package:sixam_mart/features/location/domain/services/location_service_interface.dart';

class LocationController extends GetxController implements GetxService {
  final LocationServiceInterface locationServiceInterface;

  LocationController({required this.locationServiceInterface});
}