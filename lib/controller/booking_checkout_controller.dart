import 'package:get/get.dart';

enum PageState {orderDetails, payment, complete}

enum PaymentMethodName  {digitalPayment, COS}

class BookingCheckoutController extends GetxController implements GetxService{
  PageState currentPage = PageState.orderDetails;

  var selectedPaymentMethod = PaymentMethodName.COS;
  bool showCoupon = false;
  bool cancelPayment = false;

  bool _showCouponSection = false;
  double _couponDiscount = 0;

  bool get showCouponSection => _showCouponSection;
  double get couponDiscount => _couponDiscount;


  void showHideCoupon(){
    _showCouponSection = !_showCouponSection;
    update();
  }

  void setCouponDiscount(double discount){
    _couponDiscount = discount;
    update();
  }

  void cancelPaymentOption(){
    cancelPayment = true;
    update();
  }

  void updateState(PageState _currentPage,{bool shouldUpdate = true}){
    currentPage=_currentPage;
    if(shouldUpdate){
      update();
    }
  }

  void updateDigitalPaymentOption(PaymentMethodName paymentMethodName,{bool shouldUpdate = true}){
    selectedPaymentMethod = paymentMethodName;
    if(shouldUpdate){
      update();
    }
  }





}