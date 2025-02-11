import 'package:get/get.dart';
import 'package:sixam_mart/api/api_checker.dart';
import 'package:sixam_mart/common/widgets/confirmation_dialog.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';
import 'package:sixam_mart/features/taxi_module/common/models/taxi_coupon_model.dart';
import 'package:sixam_mart/features/taxi_module/helper/cart_helper.dart';
import 'package:sixam_mart/features/taxi_module/home/domain/models/vehicle_details_model.dart';
import 'package:sixam_mart/features/taxi_module/taxi_cart_screen/widgets/trip_vehicle_list_dialog.dart';
import 'package:sixam_mart/features/taxi_module/taxi_location_screen/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/taxi_module/taxi_cart_screen/domain/models/car_cart.dart';
import 'package:sixam_mart/features/taxi_module/taxi_cart_screen/domain/models/car_cart_model.dart';
import 'package:sixam_mart/features/taxi_module/taxi_cart_screen/domain/services/taxi_cart_service_interface.dart';
import 'package:sixam_mart/features/taxi_module/taxi_order/screens/taxi_order_details_screen.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/images.dart';

class TaxiCartController extends GetxController implements GetxService {
  final TaxiCartServiceInterface taxiCartServiceInterface;

  TaxiCartController({required this.taxiCartServiceInterface});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isCouponLoading = false;
  bool get isCouponLoading => _isCouponLoading;

  CarCartModel? _carCartModel;
  CarCartModel? get carCartModel => _carCartModel;

  List<Carts> _cartList = [];
  List<Carts> get cartList => _cartList;

  double _couponDiscount = 0;
  double get couponDiscount => _couponDiscount;

  String _couponCode = '';
  String get couponCode => _couponCode;

  void removeCoupon({bool willUpdate = true}) {
    _couponDiscount = 0;
    if(willUpdate) {
      update();
    }
  }

  Future<bool> addToCart(CarCart cart) async {
    _isLoading = true;
    bool success = false;
    update();
    CarCartModel? cartModel = await taxiCartServiceInterface.addToCart(cart);
    if(cartModel != null) {
      _cartList = [];
      _cartList.addAll(cartModel.carts??[]);
      _carCartModel = cartModel;
      success = true;
    }
    _isLoading = false;
    update();

    return success;
  }

  Future<bool> getCarCartList() async {
    _isLoading = true;
    bool success = false;
    // update();
    CarCartModel? cartModel = await taxiCartServiceInterface.getCartList();
    if(cartModel != null) {
      _cartList = [];
      _cartList.addAll(cartModel.carts??[]);
      _carCartModel = cartModel;
      success = true;
    }
    _isLoading = false;
    update();

    return success;
  }

  Future<bool> clearMultipleCart(List<int> ids) async {
    _isLoading = true;
    bool success = false;
    update();
    CarCartModel? cartModel = await taxiCartServiceInterface.clearMultipleTaxiCart(ids);
    if(cartModel != null) {
      _cartList = [];
      _cartList.addAll(cartModel.carts??[]);
      _carCartModel = cartModel;
      success = true;
    }
    _isLoading = false;
    update();

    return success;
  }

  int? getCartId(int cartIndex) {
    return taxiCartServiceInterface.getCartId(cartIndex, _cartList);
  }

  int isExistInCart(int? vehicleId) {
    return taxiCartServiceInterface.isExistInCart(_cartList, vehicleId);
  }

  int getCartQuantity(int cartIndex) {
    return _cartList[cartIndex].quantity??1;
  }


  Future<void> setQuantity(bool isIncrement, int cartIndex, {int? count, int? stock}) async {
    _isLoading = true;
    update();

    if(count != null) {
      _cartList[cartIndex].quantity = count;
    } else {
      _cartList[cartIndex].quantity = await taxiCartServiceInterface.decideCarQuantity(isIncrement, _cartList, cartIndex, stock);
    }

    CarCartModel? cartModel = await taxiCartServiceInterface.updateToCart(_cartList[cartIndex].id!, _cartList[cartIndex].quantity!);
    if(cartModel != null) {
      _cartList = [];
      _cartList.addAll(cartModel.carts??[]);
      _carCartModel = cartModel;
    }
    _isLoading = false;
    update();
  }

  Future<void> removeFromCart(int cartId) async {
    _isLoading = true;
    update();

    CarCartModel? cartModel = await taxiCartServiceInterface.removeFromCart(cartId);
    if(cartModel != null) {
      _cartList = [];
      _cartList.addAll(cartModel.carts??[]);
      _carCartModel = cartModel;
    }
    _isLoading = false;
    update();

  }

  Future<bool> clearTaxiCart({int? vehicleId, int? quantity, String? pickupTime, String? rentalType}) async {
    _isLoading = true;
    update();
    bool success = await taxiCartServiceInterface.clearTaxiCart(vehicleId: vehicleId, quantity: quantity, pickupTime: pickupTime, rentalType: rentalType);
    if(success) {
      getCarCartList();
    }
    _isLoading = false;
    update();
    return success;
  }

  Future<bool> updateUserData({required CarCart cart, required int userId}) async {
    _isLoading = true;
    update();

    Response response = await taxiCartServiceInterface.updateUserData(cart: cart, userId: userId);
    if(response.statusCode != 200) {
      ApiChecker.checkApi(response, getXSnackBar: true);
    }
    _isLoading = false;
    update();
    return (response.statusCode == 200);
  }

  Future<double?> applyTaxiCoupon(String coupon, double orderAmount, int? providerId) async {
    _isCouponLoading = true;
    _couponDiscount = 0;
    update();
    TaxiCouponModel? taxiCouponModel = await taxiCartServiceInterface.applyTaxiCoupon(coupon, providerId);
    if (taxiCouponModel != null) {
      _couponCode = coupon;
      if (taxiCouponModel.minPurchase != null && taxiCouponModel.minPurchase! < orderAmount) {
        if (taxiCouponModel.discountType == 'percent') {
          if (taxiCouponModel.maxDiscount != null && taxiCouponModel.maxDiscount! > 0) {
            _couponDiscount = (taxiCouponModel.discount! * orderAmount / 100) < taxiCouponModel.maxDiscount! ? (taxiCouponModel
                .discount! * orderAmount / 100) : taxiCouponModel.maxDiscount!;
          } else {
            _couponDiscount = taxiCouponModel.discount! * orderAmount / 100;
          }
        } else {
          _couponDiscount = taxiCouponModel.discount!;
        }
        showCustomSnackBar('coupon_applied_successfully'.tr, isError: false);
      } else {
        showCustomSnackBar('${'need_minimum_purchase_is'.tr} ${PriceConverter.convertPrice(taxiCouponModel.minPurchase)}');
        _couponDiscount = 0.0;
        _couponCode = '';
      }
    }
    _isCouponLoading = false;
    update();
    return _couponDiscount;
  }


  Future<bool> tripBook({required double tripAmount, required String tripType, required int providerId, required String note, String? guestName, String? guestPhone, String? guestEmail, String? couponCode, required String scheduleTime, required bool isSchedule}) async {
    _isLoading = true;
    bool success = false;
    update();
    Response response = await taxiCartServiceInterface.tripBook(tripAmount: tripAmount, tripType: tripType, providerId: providerId, note: note, guestName: guestName, guestPhone: guestPhone, guestEmail: guestEmail, couponCode: couponCode, scheduleTime: scheduleTime, isSchedule: isSchedule);
    if(response.statusCode == 200) {
      success = true;
      _couponDiscount = 0;
      _couponCode = '';
      getCarCartList();
      if(response.body != null) {
        _isLoading = false;
       await Get.off(() => TaxiOrderDetailsScreen(tripId: int.parse(response.body.toString()), fromCheckout: true), duration: const Duration(milliseconds: 100));
      }
      Get.find<TaxiLocationController>().initialSetup();
    }
    _isLoading = false;
    update();

    return success;
  }

  void decideAddToCart(TaxiCartController taxiCartController, CarCart cart, VehicleModel vehicle) {
    String vehicleRentalType = '';
    bool haveBothTripType = vehicle.tripHourly! && vehicle.tripDistance!;
    UserData? userData = taxiCartController.carCartModel!.userData!;

    if(vehicle.tripHourly!) {
      vehicleRentalType = 'hourly';
    } else if(vehicle.tripDistance!) {
      vehicleRentalType = 'distance_wise';
    }

    print('======type ==> haveBothTripType: $haveBothTripType , vehicleRentalType : $vehicleRentalType// : ${taxiCartController.cartList[0].providerId == vehicle.providerId && vehicleRentalType == taxiCartController.carCartModel!.userData!.rentalType}');
    if(taxiCartController.cartList[0].providerId != vehicle.providerId) {
      Get.dialog(ConfirmationDialog(
        icon: Images.warning,
        title: 'are_you_sure_to_reset'.tr,
        description: 'another_vendors_car_exist_in_your_cart'.tr,
        onYesPressed: () {
          Get.back();
          Get.find<TaxiCartController>().clearTaxiCart(
            vehicleId: vehicle.id,
            quantity: 1,
            pickupTime: userData.pickupTime,
            rentalType: userData.rentalType,
          ).then((success) async {
            if(success) {
              taxiCartController.addToCart(cart);
            }
          });

        },
      ), barrierDismissible: false);
    } else if(!haveBothTripType && taxiCartController.cartList[0].providerId == vehicle.providerId && vehicleRentalType.isNotEmpty) {
      cart.rentalType = vehicleRentalType;

      Get.dialog(ConfirmationDialog(
        icon: Images.warning,
        title: 'do_you_want_to_change_trip_type'.tr,
        description: 'Cart_rental_type_is_not_similler_with_vehicle_rental_type'.tr,
        onYesPressed: () {
          Get.back();
          bool isCartExistType = CartHelper.checkTypeInCart(taxiCartController.cartList, vehicleRentalType);
          CarCart userInfo = CarCart(
            applyMethod: true, distance: userData.distance, destinationTime: userData.destinationTime,
            rentalType: vehicleRentalType, estimatedHour: '${userData.estimatedHours??0}',
          );

          if(isCartExistType) {
            taxiCartController.updateUserData(cart: userInfo, userId: userData.id!).then((success) async {
              if(success) {
                await taxiCartController.addToCart(cart);
                await taxiCartController.getCarCartList();
                Get.back();
              }
            });
          } else {
            Get.back();
            Get.dialog(TripVehicleListDialog(rentalType: vehicleRentalType, cart: userInfo, userId: userData.id!, newVehicle: cart));
          }
        },
      ));
    } else {
      taxiCartController.addToCart(cart);
    }
  }


}