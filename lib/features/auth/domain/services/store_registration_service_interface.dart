import 'package:image_picker/image_picker.dart';
import 'package:sixam_mart/data/model/response/module_model.dart';
import 'package:sixam_mart/data/model/response/zone_model.dart';
import 'package:sixam_mart/features/auth/domain/models/store_body_model.dart';

abstract class StoreRegistrationServiceInterface{
  Future<List<ZoneModel>?> getZoneList();
  int? prepareSelectedZoneIndex(List<int>? zoneIds, List<ZoneModel>? zoneList);
  Future<List<ModuleModel>?> getModules(int? zoneId);
  Future<void> registerStore(StoreBodyModel store, XFile? logo, XFile? cover);
}