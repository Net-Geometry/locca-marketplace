import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sixam_mart/data/api/api_client.dart';
import 'package:sixam_mart/features/wallet/domain/repositories/wallet_repository_interface.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:universal_html/html.dart' as html;

class WalletRepository implements WalletRepositoryInterface{
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;
  WalletRepository( {required this.apiClient, required this.sharedPreferences});

  @override
  Future<Response> getWalletTransactionList(String offset, String sortingType) async {
    return await apiClient.getData('${AppConstants.walletTransactionUri}?offset=$offset&limit=10&type=$sortingType');
  }

  @override
  Future<Response> getLoyaltyTransactionList(String offset) async {
    return await apiClient.getData('${AppConstants.loyaltyTransactionUri}?offset=$offset&limit=10');
  }

  @override
  Future<Response> pointToWallet({int? point}) async {
    return await apiClient.postData(AppConstants.loyaltyPointTransferUri, {"point": point});
  }

  @override
  Future<Response> addFundToWallet(double amount, String paymentMethod) async {
    String? hostname = html.window.location.hostname;
    String protocol = html.window.location.protocol;

    return await apiClient.postData(AppConstants.addFundUri,
      {
        "amount": amount,
        "payment_method": paymentMethod,
        "payment_platform": GetPlatform.isWeb ? 'web' : '',
        "callback": '$protocol//$hostname${RouteHelper.wallet}',
      }
    );
  }

  @override
  Future<Response> getWalletBonusList() async {
    return await apiClient.getData(AppConstants.walletBonusUri);
  }

  @override
  Future<void> setWalletAccessToken(String token) {
    return sharedPreferences.setString(AppConstants.walletAccessToken, token);
  }

  @override
  String getWalletAccessToken() {
    return sharedPreferences.getString(AppConstants.walletAccessToken) ?? "";
  }

  @override
  Future add(value) {
    throw UnimplementedError();
  }

  @override
  Future delete(int? id) {
    throw UnimplementedError();
  }

  @override
  Future get(String? id) {
    throw UnimplementedError();
  }

  @override
  Future getList({int? offset}) {
    throw UnimplementedError();
  }

  @override
  Future update(Map<String, dynamic> body, int? id) {
    throw UnimplementedError();
  }

  
}