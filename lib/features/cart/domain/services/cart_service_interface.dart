import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/data/model/response/module_model.dart';
import 'package:sixam_mart/features/cart/domain/models/cart_model.dart';

abstract class CartServiceInterface {
  int availableSelectedIndex(int selectedIndex, int index);
  ModuleModel? forcefullySetModule(ModuleModel? module, List<ModuleModel>? moduleList, int moduleId);
  List<AddOns> prepareAddonList(CartModel cartModel);
  double calculateAddonPrice(double addOns, List<AddOns> addOnList, CartModel cartModel);
  double calculateVariationPrice(bool isFoodVariation, CartModel cartModel, double? discount, String? discountType, double variationPrice);
  double calculateVariationWithoutDiscountPrice(bool isFoodVariation, CartModel cartModel);
  bool checkVariation(bool isFoodVariation, CartModel cartModel);
  Future<void> addSharedPrefCartList(List<CartModel> cartProductList);
  int? getCartId(int cartIndex, List<CartModel> cartList);
  int decideItemQuantity(bool isIncrement, List<CartModel> cartList, int cartIndex, int? stock, int ? quantityLimit, bool moduleStock);
  double calculateDiscountedPrice(CartModel cartModel, int quantity, bool isFoodVariation);
}