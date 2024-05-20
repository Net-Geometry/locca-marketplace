import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/models/storage_model.dart';
import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:flutter/cupertino.dart';

class CustomImage extends StatelessWidget {
  final String image;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final bool isNotification;
  final String placeholder;
  final Storage? storage;
  final String? type;
  final bool isLandingImage;
  final bool isBannerImage;
  final String? s3Type;
  final String? publicType;
  const CustomImage({super.key, required this.image, this.height, this.width, this.fit = BoxFit.cover, this.isNotification = false, this.placeholder = '',
    this.storage, this.type, this.isLandingImage = false , this.isBannerImage = false, this.s3Type, this.publicType});

  @override
  Widget build(BuildContext context) {
    String? imageBaseUrl = isLandingImage ? _decideLandingUrl(storage, type) : isBannerImage ?_decideBannerUrl(storage, s3Type, publicType) : _decideBaseUrl(storage, type);

    if (kDebugMode) {
      print('========Image======> $imageBaseUrl/$image');
    }

    return CachedNetworkImage(
      imageUrl: '$imageBaseUrl/$image', height: height, width: width, fit: fit,
      placeholder: (context, url) => Image.asset(placeholder.isNotEmpty ? placeholder : isNotification ? Images.notificationPlaceholder : Images.placeholder, height: height, width: width, fit: fit),
      errorWidget: (context, url, error) => Image.asset(placeholder.isNotEmpty ? placeholder : isNotification ? Images.notificationPlaceholder : Images.placeholder, height: height, width: width, fit: fit),
    );
  }

  String? _decideBaseUrl(Storage? storage, String? type) {
    if(storage != null && storage.value != null && storage.value == 's3') {
      return Get.find<SplashController>().configModel!.s3BaseUrls!.toJson()[type??''];
    }else{
      return Get.find<SplashController>().configModel!.baseUrls!.toJson()[type??''];
    }
  }

  String? _decideLandingUrl(Storage? storage, String? type) {
    if(storage != null && storage.value != null && storage.value == 's3') {
      return Get.find<SplashController>().landingModel!.s3BaseUrls!.toJson()[type??''];
    }else {
      return Get.find<SplashController>().landingModel!.baseUrls!.toJson()[type??''];
    }
  }

  String? _decideBannerUrl(Storage? storage, String? s3Type, String? publicType) {
    if(storage != null && storage.value != null && storage.value == 's3') {
      return s3Type;
    }else{
      return publicType;
    }
  }

}

