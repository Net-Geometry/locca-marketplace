import 'package:get/get.dart';
import 'package:sixam_mart/features/item/domain/repositories/campaign_repository_interface.dart';
import 'package:sixam_mart/features/item/domain/services/campaign_service_interface.dart';

class CampaignService implements CampaignServiceInterface {
  final CampaignRepositoryInterface campaignRepositoryInterface;
  CampaignService({required this.campaignRepositoryInterface});

  @override
  Future<Response> getBasicCampaignList() async {
    return await campaignRepositoryInterface.getBasicCampaignList();
  }

  @override
  Future<Response> getCampaignDetails(String campaignID) async {
    return await campaignRepositoryInterface.getCampaignDetails(campaignID);
  }

  @override
  Future<Response> getItemCampaignList() async {
    return await campaignRepositoryInterface.getItemCampaignList();
  }

}