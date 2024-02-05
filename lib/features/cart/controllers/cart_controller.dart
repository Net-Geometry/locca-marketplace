import 'package:get/get.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/data/model/response/module_model.dart';
import 'package:sixam_mart/features/cart/domain/models/cart_model.dart';
import 'package:sixam_mart/features/cart/domain/models/online_cart_model.dart';
import 'package:sixam_mart/features/cart/domain/services/cart_service_interface.dart';
import 'package:sixam_mart/features/home/screens/home_screen.dart';
import 'package:sixam_mart/features/item/controllers/item_controller.dart';
import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart/helper/date_converter.dart';
import 'package:sixam_mart/helper/price_converter.dart';

class CartController extends GetxController implements GetxService {
  final CartServiceInterface cartServiceInterface;

  CartController({required this.cartServiceInterface});

  List<CartModel> _cartList = [];
  List<CartModel> get cartList => _cartList;

  List<OnlineCartModel> _onlineCartList = [];
  List<OnlineCartModel> get onlineCartList => _onlineCartList;

  double _subTotal = 0;
  double get subTotal => _subTotal;

  double _itemPrice = 0;
  double get itemPrice => _itemPrice;

  double _itemDiscountPrice = 0;
  double get itemDiscountPrice => _itemDiscountPrice;

  double _addOns = 0;
  double get addOns => _addOns;

  double _variationPrice = 0;
  double get variationPrice => _variationPrice;

  List<List<AddOns>> _addOnsList = [];
  List<List<AddOns>> get addOnsList => _addOnsList;

  List<bool> _availableList = [];
  List<bool> get availableList => _availableList;

  List<String> notAvailableList = ['Remove it from my cart', 'I’ll wait until it’s restocked', 'Please cancel the order', 'Call me ASAP', 'Notify me when it’s back'];
  bool _addCutlery = false;
  bool get addCutlery => _addCutlery;

  int _notAvailableIndex = -1;
  int get notAvailableIndex => _notAvailableIndex;

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void setAvailableIndex(int index, {bool isUpdate = true}) {
    _notAvailableIndex = cartServiceInterface.availableSelectedIndex(_notAvailableIndex, index);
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

  Future<void> forcefullySetModule(int moduleId) async {
    ModuleModel? module = cartServiceInterface.forcefullySetModule(Get.find<SplashController>().module, Get.find<SplashController>().moduleList, moduleId);
    if(module != null) {
      await Get.find<SplashController>().setModule(module);
      HomeScreen.loadData(true);
    }
  }

  double calculationCart() {
    _addOnsList = [];
    _availableList = [];
    _itemPrice = 0;
    _itemDiscountPrice = 0;
    _addOns = 0;
    _variationPrice = 0;
    bool isFoodVariation = false;
    double variationWithoutDiscountPrice = 0;
    bool haveVariation = false;
    for (var cartModel in cartList) {

      isFoodVariation = Get.find<SplashController>().getModuleConfig(cartModel.item!.moduleType).newVariation!;
      double? discount = cartModel.item!.storeDiscount == 0 ? cartModel.item!.discount : cartModel.item!.storeDiscount;
      String? discountType = cartModel.item!.storeDiscount == 0 ? cartModel.item!.discountType : 'percent';

      List<AddOns> addOnList = cartServiceInterface.prepareAddonList(cartModel);

      _addOnsList.add(addOnList);
      _availableList.add(DateConverter.isAvailable(cartModel.item!.availableTimeStarts, cartModel.item!.availableTimeEnds));

      _addOns = cartServiceInterface.calculateAddonPrice(_addOns, addOnList, cartModel);

      _variationPrice += cartServiceInterface.calculateVariationPrice(isFoodVariation, cartModel, discount, discountType, _variationPrice);

      variationWithoutDiscountPrice = cartServiceInterface.calculateVariationWithoutDiscountPrice(isFoodVariation, cartModel);
      haveVariation = cartServiceInterface.checkVariation(isFoodVariation, cartModel);

      double price = haveVariation ? variationWithoutDiscountPrice : (cartModel.item!.price! * cartModel.quantity!);
      double discountPrice = haveVariation ? (variationWithoutDiscountPrice - _variationPrice) : (price - (PriceConverter.convertWithDiscount(cartModel.item!.price!, discount, discountType)! * cartModel.quantity!));

      _itemPrice = _itemPrice + price;
      _itemDiscountPrice = _itemDiscountPrice + discountPrice;

      haveVariation = false;
    }
    if(isFoodVariation){
      _subTotal = (_itemPrice - _itemDiscountPrice) + _addOns + _variationPrice;
    } else {
      _subTotal = (_itemPrice - _itemDiscountPrice);
    }

    return _subTotal;
  }

  void getCartData() {
    getCartDataOnline();
  }

  Future<void> addToCart(CartModel cartModel, int? index) async {
    if(index != null && index != -1) {
      _cartList.replaceRange(index, index+1, [cartModel]);
    }else {
      _cartList.add(cartModel);
    }
    Get.find<ItemController>().setExistInCart(cartModel.item, notify: true);
    await cartServiceInterface.addSharedPrefCartList(_cartList);

    calculationCart();
    update();
  }

  int? getCartId(int cartIndex) {
    return cartServiceInterface.getCartId(cartIndex, _cartList);
  }

  void setQuantity(bool isIncrement, int cartIndex, int? stock, int ? quantityLimit) {
    _isLoading = true;
    update();

    _cartList[cartIndex].quantity = cartServiceInterface.decideItemQuantity(isIncrement, _cartList, cartIndex, stock, quantityLimit, Get.find<SplashController>().configModel!.moduleConfig!.module!.stock!);

    double discountedPrice = cartServiceInterface.calculateDiscountedPrice(_cartList[cartIndex], _cartList[cartIndex].quantity!, Get.find<SplashController>().getModuleConfig(_cartList[cartIndex].item!.moduleType).newVariation!);
    if(Get.find<SplashController>().getModuleConfig(_cartList[cartIndex].item!.moduleType).newVariation!) {
      Get.find<ItemController>().setExistInCart(_cartList[cartIndex].item, notify: true);
    }

    updateCartQuantityOnline(_cartList[cartIndex].id!, discountedPrice, _cartList[cartIndex].quantity!);

  }

  void removeFromCart(int index, {Item? item}) {
    removeCartItemOnline(_cartList[index].id!, item: item);
    if(Get.find<ItemController>().item != null) {
      Get.find<ItemController>().cartIndexSet();
    }

  }

  void removeAddOn(int index, int addOnIndex) {
    _cartList[index].addOnIds!.removeAt(addOnIndex);
    cartRepo.addToCartList(_cartList);
    calculationCart();
    update();
  }

  void clearCartList() {
    _cartList = [];
    if((AuthHelper.isLoggedIn() || AuthHelper.isGuestLoggedIn()) && (Get.find<SplashController>().module != null || Get.find<SplashController>().cacheModule != null)) {
      clearCartOnline();
    }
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

  Future<bool> addToCartOnline(OnlineCart cart) async {
    _isLoading = true;
    bool success = false;
    update();
    Response response = await cartRepo.addToCartOnline(cart);
    if(response.statusCode == 200) {
      _onlineCartList = [];
      _cartList = [];
      response.body.forEach((cart) => _onlineCartList.add(OnlineCartModel.fromJson(cart)));
      _cartList.addAll(CartHelper.formatOnlineCartToLocalCart(onlineCartModel: _onlineCartList));
      calculationCart();
      success = true;
    }else {
      ApiChecker.checkApi(response);
    }
    _isLoading = false;
    update();

    return success;
  }

  Future<bool> updateCartOnline(OnlineCart cart) async {
    _isLoading = true;
    bool success = false;
    update();
    Response response = await cartRepo.updateCartOnline(cart);
    if(response.statusCode == 200) {
      _onlineCartList = [];
      _cartList = [];
      response.body.forEach((cart) => _onlineCartList.add(OnlineCartModel.fromJson(cart)));
      _cartList.addAll(CartHelper.formatOnlineCartToLocalCart(onlineCartModel: _onlineCartList));
      calculationCart();
      success = true;
    }else {
      ApiChecker.checkApi(response);
    }
    _isLoading = false;
    update();

    return success;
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
    if(Get.find<SplashController>().module != null || Get.find<SplashController>().cacheModule != null) {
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
  }

  Future<bool> removeCartItemOnline(int cartId, {Item? item}) async {
    _isLoading = true;
    bool isSuccess = false;
    update();
    Response response = await cartRepo.removeCartItemOnline(cartId, AuthHelper.isLoggedIn() ? null : AuthHelper.getGuestId());
    if(response.statusCode == 200) {
      isSuccess = true;
      await getCartDataOnline();
      if(item != null) {
        Get.find<ItemController>().setExistInCart(item, notify: true);
      }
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

  String cartVariant(int itemId) {
    String variant = '';
    for(CartModel cart in _cartList) {
      if(cart.item!.id == itemId) {
        if(!Get.find<SplashController>().getModuleConfig(cart.item!.moduleType).newVariation!) {
          variant = (cart.variation != null && cart.variation!.isNotEmpty) ? cart.variation![0].type! : '';
        }
      }
    }
    return variant;
  }


}