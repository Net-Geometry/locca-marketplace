
import 'package:sixam_mart/features/texi_module_new/domain/models/coupons_model_new.dart';

class CouponsRepositoryNew {
  static final List<CouponsModelNew> coupons = [
    CouponsModelNew(code: 'NewUser', discount: '10%'),
    CouponsModelNew(code: 'Holiday', discount: '15%'),
    CouponsModelNew(code: 'SpecialOffer', discount: '20%'),
  ];

  List<CouponsModelNew> getCoupons() {
    return coupons;
  }
}
