import 'package:sixam_mart/features/parcel/domain/repositories/parcel_repo_interface.dart';
import 'package:sixam_mart/features/parcel/domain/services/parcel_service_interface.dart';

class ParcelService implements ParcelServiceInterface{
  final ParcelRepoInterface addressRepoInterface;
  ParcelService({required this.addressRepoInterface});

}