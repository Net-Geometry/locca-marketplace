import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class CampaignRepositoryInterface implements RepositoryInterface {
  Future<dynamic> getBasicCampaignList();
  Future<dynamic> getCampaignDetails(String campaignID);
  Future<dynamic> getItemCampaignList();
}