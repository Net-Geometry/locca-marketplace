import 'package:get/get.dart';
import 'package:sixam_mart/features/profile/controllers/profile_controller.dart';
import 'package:sixam_mart/data/api/api_checker.dart';
import 'package:sixam_mart/data/model/body/wallet_filter_body.dart';
import 'package:sixam_mart/data/model/response/fund_bonus_body.dart';
import 'package:sixam_mart/data/model/response/wallet_model.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';
import 'package:universal_html/html.dart' as html;
import 'package:sixam_mart/features/wallet/domain/services/wallet_service_interface.dart';

class WalletController extends GetxController implements GetxService {
  final WalletServiceInterface walletServiceInterface;
  WalletController({required this.walletServiceInterface});

  List<Transaction>? _transactionList;
  List<Transaction>? get transactionList => _transactionList;
  
  List<String> _offsetList = [];
  
  int _offset = 1;
  int get offset => _offset;
  
  int? _pageSize;
  int? get popularPageSize => _pageSize;
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  
  String? _digitalPaymentName;
  String? get digitalPaymentName => _digitalPaymentName;
  
  bool _amountEmpty = true;
  bool get amountEmpty => _amountEmpty;
  
  List<FundBonusBody>? _fundBonusList;
  List<FundBonusBody>? get fundBonusList => _fundBonusList;
  
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;
  
  String _type = 'all';
  String get type => _type;
  
  List<WalletFilterBody> _walletFilterList = [];
  List<WalletFilterBody> get walletFilterList => _walletFilterList;

  void setWalletFilerType(String type, {bool isUpdate = true}) {
    _type = type;
    if(isUpdate) {
      update();
    }
  }

  void insertFilterList(){
    _walletFilterList = [];
    for(int i=0; i < AppConstants.walletTransactionSortingList.length; i++){
      _walletFilterList.add(WalletFilterBody.fromJson(AppConstants.walletTransactionSortingList[i]));
    }
  }

  void changeDigitalPaymentName(String name, {bool isUpdate = true}){
    _digitalPaymentName = name;
    if(isUpdate) {
      update();
    }
  }

  void isTextFieldEmpty(String value, {bool isUpdate = true}){
    _amountEmpty = value.isNotEmpty;
    if(isUpdate) {
      update();
    }
  }

  void setOffset(int offset) {
    _offset = offset;
  }
  void showBottomLoader() {
    _isLoading = true;
    update();
  }

  Future<void> getWalletTransactionList(String offset, bool reload, bool isWallet, String walletType) async {
    if(offset == '1' || reload) {
      _offsetList = [];
      _offset = 1;
      _transactionList = null;
      if(reload) {
        update();
      }

    }
    if (!_offsetList.contains(offset)) {
      _offsetList.add(offset);
      Response response;
      if(isWallet){
        response = await walletServiceInterface.getWalletTransactionList(offset, walletType);
      }else{
        response = await walletServiceInterface.getLoyaltyTransactionList(offset);
      }

      if (response.statusCode == 200) {
        if (offset == '1') {
          _transactionList = [];
        }
        _transactionList!.addAll(WalletModel.fromJson(response.body).data!);
        _pageSize = WalletModel.fromJson(response.body).totalSize;

        _isLoading = false;
        update();
      } else {
        ApiChecker.checkApi(response);
      }
    } else {
      if(isLoading) {
        _isLoading = false;
        update();
      }
    }
  }

  Future<void> pointToWallet(int point, bool fromWallet) async {
    _isLoading = true;
    update();
    Response response = await walletServiceInterface.pointToWallet(point: point);
    if (response.statusCode == 200) {
      Get.back();
      setWalletFilerType('all');
      getWalletTransactionList('1', true, fromWallet, 'all');
      Get.find<ProfileController>().getUserInfo();
      showCustomSnackBar('converted_successfully_transfer_to_your_wallet'.tr, isError: false);
    } else {
      ApiChecker.checkApi(response);
    }
    _isLoading = false;
    update();
  }

  Future<void> addFundToWallet(double amount, String paymentMethod) async {
    _isLoading = true;
    update();
    Response response = await walletServiceInterface.addFundToWallet(amount, paymentMethod);
    if (response.statusCode == 200) {
      String redirectUrl = response.body['redirect_link'];
      Get.back();
      if(GetPlatform.isWeb) {

        html.window.open(redirectUrl,"_self");
      } else{
        Get.toNamed(RouteHelper.getPaymentRoute('0', 0, '', 0, false, '', addFundUrl: redirectUrl, guestId: ''));
      }
    } else {
      ApiChecker.checkApi(response);
    }
    _isLoading = false;
    update();
  }

  Future<void> getWalletBonusList({bool isUpdate = true}) async {
    _isLoading = true;
    if(isUpdate) {
      update();
    }

    Response response = await walletServiceInterface.getWalletBonusList();
    if (response.statusCode == 200) {
      _fundBonusList = [];
      response.body.forEach((value){
        _fundBonusList!.add(FundBonusBody.fromJson(value));
      });

      _isLoading = false;
      update();
    } else {
      ApiChecker.checkApi(response);
    }
  }

  void setCurrentIndex(int index, bool notify) {
    _currentIndex = index;
    if(notify) {
      update();
    }
  }

  void setWalletAccessToken(String accessToken){
    walletServiceInterface.setWalletAccessToken(accessToken);
  }

  String getWalletAccessToken (){
    return walletServiceInterface.getWalletAccessToken();
  }

}