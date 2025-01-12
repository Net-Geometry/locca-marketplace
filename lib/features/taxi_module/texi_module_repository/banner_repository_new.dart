import '../domain/models/banner_model_new.dart';

class BannerRepositoryNew {
  static final List<BannerModelNew> bannerNew = [
    BannerModelNew(image: 'assets/image/car_toyota.jpeg'),
    BannerModelNew(image: 'assets/image/car_mahindra.jpg'),
    BannerModelNew(image: 'assets/image/car_mustang.jpeg'),
    BannerModelNew(image: 'assets/image/car_audi.jpg'),
    BannerModelNew(image: 'assets/image/car_toyota.jpeg'),
  ];

  List<BannerModelNew> getCoupons() {
    return bannerNew;
  }
}
