import 'package:get/get.dart';
import 'package:sixam_mart/features/parcel/domain/services/parcel_service_interface.dart';

class ParcelController extends GetxController implements GetxService {
  final ParcelServiceInterface parcelServiceInterface;
  ParcelController({required this.parcelServiceInterface});

}