abstract class CampaignServiceInterface {
  Future<dynamic> getBasicCampaignList();
  Future<dynamic> getCampaignDetails(String campaignID);
  Future<dynamic> getItemCampaignList();
}