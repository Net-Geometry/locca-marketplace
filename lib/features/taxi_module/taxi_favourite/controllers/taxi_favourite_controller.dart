import 'package:get/get.dart';
import 'package:sixam_mart/features/taxi_module/taxi_favourite/domain/services/taxi_favourite_service_interface.dart';

class TaxiFavouriteController extends GetxController implements GetxService {
  final TaxiFavouriteServiceInterface taxiFavouriteServiceInterface;

  TaxiFavouriteController({required this.taxiFavouriteServiceInterface});

  Future<void> getFavouriteTaxiList() async {}
}