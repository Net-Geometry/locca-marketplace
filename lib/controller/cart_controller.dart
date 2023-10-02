import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/item_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/data/api/api_checker.dart';
import 'package:sixam_mart/data/model/body/place_order_body.dart';
import 'package:sixam_mart/data/model/response/cart_model.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/data/model/response/module_model.dart';
import 'package:sixam_mart/data/model/response/online_cart_model.dart';
import 'package:sixam_mart/data/repository/cart_repo.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/helper/cart_helper.dart';
import 'package:sixam_mart/helper/date_converter.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';

class CartController extends GetxController implements GetxService {
  final CartRepo cartRepo;
  CartController({required this.cartRepo});

  List<CartModel> _cartList = [];
  List<OnlineCartModel> _onlineCartList = [];

  double _subTotal = 0;
  double _itemPrice = 0;
  double _itemDiscountPrice = 0;
  double _addOns = 0;
  List<List<AddOns>> _addOnsList = [];
  List<bool> _availableList = [];
  List<String> notAvailableList = ['Remove it from my cart', 'I’ll wait until it’s restocked', 'Please cancel the order', 'Call me ASAP', 'Notify me when it’s back'];
  bool _addCutlery = false;
  int _notAvailableIndex = -1;
  int _currentIndex = 0;
  bool _isLoading = false;

  List<CartModel> get cartList => _cartList;
  List<OnlineCartModel> get onlineCartList => _onlineCartList;
  double get subTotal => _subTotal;
  double get itemPrice => _itemPrice;
  double get itemDiscountPrice => _itemDiscountPrice;
  double get addOns => _addOns;
  List<List<AddOns>> get addOnsList => _addOnsList;
  List<bool> get availableList => _availableList;
  bool get addCutlery => _addCutlery;
  int get notAvailableIndex => _notAvailableIndex;
  int get currentIndex => _currentIndex;
  bool get isLoading => _isLoading;


  void setAvailableIndex(int index, {bool isUpdate = true}){
    if(_notAvailableIndex == index){
      _notAvailableIndex = -1;
    }else {
      _notAvailableIndex = index;
    }
    if(isUpdate) {
      update();
    }
  }

  void updateCutlery({bool isUpdate = true}){
    _addCutlery = !_addCutlery;
    if(isUpdate) {
      update();
    }
  }

  void forcefullySetModule(int moduleId){
    if(Get.find<SplashController>().module == null){
      if(Get.find<SplashController>().moduleList != null) {
        for(ModuleModel module in Get.find<SplashController>().moduleList!) {
          if(module.id == moduleId) {
            Get.find<SplashController>().setModule(module);
            break;
          }
        }
      }
    }
  }

  double calculationCart() {
    _addOnsList = [];
    _availableList = [];
    _itemPrice = 0;
    _itemDiscountPrice = 0;
    _addOns = 0;
    for (var cartModel in cartList) {

      List<AddOns> addOnList = [];
      for (var addOnId in cartModel.addOnIds!) {
        for(AddOns addOns in cartModel.item!.addOns!) {
          if(addOns.id == addOnId.id) {
            addOnList.add(addOns);
            break;
          }
        }
      }
      _addOnsList.add(addOnList);

      _availableList.add(DateConverter.isAvailable(cartModel.item!.availableTimeStarts, cartModel.item!.availableTimeEnds));

      for(int index=0; index<addOnList.length; index++) {
        _addOns = _addOns + (addOnList[index].price! * cartModel.addOnIds![index].quantity!);
      }
      _itemPrice = _itemPrice + (cartModel.price! * cartModel.quantity!);
      _itemDiscountPrice = _itemDiscountPrice + ((cartModel.price! - (cartModel.discountedPrice ?? 0)) * cartModel.quantity!);
    }
    _subTotal = (_itemPrice - _itemDiscountPrice) + _addOns;

    return _subTotal;
  }

  void getCartData() {
    getCartDataOnline();
  }

  void addToCart(CartModel cartModel, int? index) {
    if(index != null && index != -1) {
      _cartList.replaceRange(index, index+1, [cartModel]);
    }else {
      _cartList.add(cartModel);
    }
    Get.find<ItemController>().setExistInCart(cartModel.item, notify: true);
    cartRepo.addToCartList(_cartList);

    calculationCart();
    update();
  }

  void setQuantity(bool isIncrement, int cartIndex, int? stock, int ? quantityLimit) {
    if (isIncrement) {
      if(Get.find<SplashController>().configModel!.moduleConfig!.module!.stock! && cartList[cartIndex].quantity! >= stock!) {
        showCustomSnackBar('out_of_stock'.tr);
      }else if(quantityLimit != null){
        if(_cartList[cartIndex].quantity! >= quantityLimit && quantityLimit != 0) {
          showCustomSnackBar('${'maximum_quantity_limit'.tr} $quantityLimit');
        } else {
          _cartList[cartIndex].quantity = _cartList[cartIndex].quantity! + 1;
        }
      } else {
        _cartList[cartIndex].quantity = _cartList[cartIndex].quantity! + 1;
      }
    } else {
      _cartList[cartIndex].quantity = _cartList[cartIndex].quantity! - 1;
    }
    cartRepo.addToCartList(_cartList);

    calculationCart();

    updateCartQuantityOnline(_cartList[cartIndex].id!, _cartList[cartIndex].price!, _cartList[cartIndex].quantity!);

    update();
  }

  void removeFromCart(int index) {
    removeCartItemOnline(_cartList[index].id!);
    // _cartList.removeAt(index);
    // cartRepo.addToCartList(_cartList);
    if(Get.find<ItemController>().item != null) {
      Get.find<ItemController>().setExistInCart(Get.find<ItemController>().item, notify: true);
    }
    // calculationCart();
    // update();

  }

  void removeAddOn(int index, int addOnIndex) {
    _cartList[index].addOnIds!.removeAt(addOnIndex);
    cartRepo.addToCartList(_cartList);
    calculationCart();
    update();
  }

  void clearCartList() {
    // _cartList = [];
    // cartRepo.addToCartList(_cartList);
    // calculationCart();
    // update();
    clearCartOnline();
  }

  int isExistInCart(int? itemID, String variationType, bool isUpdate, int? cartIndex) {
    for(int index=0; index<_cartList.length; index++) {
      if(_cartList[index].item!.id == itemID && (_cartList[index].variation!.isNotEmpty ? _cartList[index].variation![0].type
          == variationType : true)) {
        if((isUpdate && index == cartIndex)) {
          return -1;
        }else {
          return index;
        }
      }
    }
    return -1;
  }

  bool existAnotherStoreItem(int? storeID, int? moduleId) {
    for(CartModel cartModel in _cartList) {
      if(cartModel.item!.storeId != storeID && cartModel.item!.moduleId == moduleId) {
        return true;
      }
    }
    return false;
  }

  void removeAllAndAddToCart(CartModel cartModel) async {
    _cartList = [];
    for(CartModel cartItem in cartRepo.getCartList()) {
      if(cartItem.item!.moduleId != cartModel.item!.moduleId) {
        _cartList.add(cartItem);
      }
    }
    _cartList.add(cartModel);
    await cartRepo.addToCartList(_cartList);
    getCartData();
    calculationCart();
    Get.find<ItemController>().setExistInCart(cartModel.item, notify: true);
    update();
  }

  void setCurrentIndex(int index, bool notify) {
    _currentIndex = index;
    if(notify) {
      update();
    }
  }

  Future<void> addToCartOnline(OnlineCart cart) async {
    _isLoading = true;
    update();
    Response response = await cartRepo.addToCartOnline(cart);
    if(response.statusCode == 200) {
      _onlineCartList = [];
      _cartList = [];
      response.body.forEach((cart) => _onlineCartList.add(OnlineCartModel.fromJson(cart)));

      _cartList.addAll(CartHelper.formatOnlineCartToLocalCart(onlineCartModel: _onlineCartList));
      calculationCart();
    }else {
      ApiChecker.checkApi(response);
    }
    _isLoading = false;
    update();
  }

  Future<void> updateCartOnline(OnlineCart cart) async {
    _isLoading = true;
    update();
    Response response = await cartRepo.updateCartOnline(cart);
    if(response.statusCode == 200) {
      _onlineCartList = [];
      _cartList = [];
      response.body.forEach((cart) => _onlineCartList.add(OnlineCartModel.fromJson(cart)));

      _cartList.addAll(CartHelper.formatOnlineCartToLocalCart(onlineCartModel: _onlineCartList));
      calculationCart();


    }else {
      ApiChecker.checkApi(response);
    }
    _isLoading = false;
    update();
  }

  Future<void> updateCartQuantityOnline(int cartId, double price, int quantity) async {
    _isLoading = true;
    update();
    Response response = await cartRepo.updateCartQuantityOnline(cartId, price, quantity);
    if(response.statusCode == 200) {
      getCartDataOnline();
      calculationCart();

    }else {
      ApiChecker.checkApi(response);
    }
    _isLoading = false;
    update();
  }

  Future<void> getCartDataOnline() async {
    _isLoading = true;
    Response response = await cartRepo.getCartDataOnline();
    if(response.statusCode == 200) {
      _onlineCartList = [];
      _cartList = [];
      response.body.forEach((cart) => _onlineCartList.add(OnlineCartModel.fromJson(cart)));

      _cartList.addAll(CartHelper.formatOnlineCartToLocalCart(onlineCartModel: _onlineCartList));
      calculationCart();

    }else {
      ApiChecker.checkApi(response);
    }
    _isLoading = false;
    update();
  }

  Future<bool> removeCartItemOnline(int cartId) async {
    _isLoading = true;
    bool isSuccess = false;
    update();
    Response response = await cartRepo.removeCartItemOnline(cartId, Get.find<AuthController>().isLoggedIn() ? null : Get.find<AuthController>().getGuestId());
    if(response.statusCode == 200) {
      isSuccess = true;
      getCartDataOnline();
    }else {
      ApiChecker.checkApi(response);
    }
    _isLoading = false;
    update();
    return isSuccess;
  }

  Future<bool> clearCartOnline() async {
    _isLoading = true;
    bool isSuccess = false;
    update();
    Response response = await cartRepo.clearCartOnline();
    if(response.statusCode == 200) {
      isSuccess = true;
      getCartDataOnline();
    }else {
      ApiChecker.checkApi(response);
    }
    _isLoading = false;
    update();
    return isSuccess;
  }

  int cartQuantity(int itemId) {
    int quantity = 0;
    for(CartModel cart in _cartList) {
      if(cart.item!.id == itemId) {
        quantity += cart.quantity!;
      }
    }
    return quantity;
  }

}
