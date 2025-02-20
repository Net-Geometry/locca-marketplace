import 'package:sixam_mart/features/taxi_module/taxi_location_screen/domain/repository/taxi_repository_interface.dart';
import 'package:sixam_mart/features/taxi_module/taxi_location_screen/domain/services/taxi_location_service_interface.dart';

class TaxiLocationService implements TaxiLocationServiceInterface{
  TaxiRepositoryInterface taxiRepositoryInterface;
  TaxiLocationService({required this.taxiRepositoryInterface});
}