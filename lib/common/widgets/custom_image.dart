import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/models/storage_model.dart';
import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:flutter/cupertino.dart';

import '../../features/item/domain/models/item_model.dart';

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
  const CustomImage({super.key, required this.image, this.height, this.width, this.fit = BoxFit.cover, this.isNotification = false, this.placeholder = '', this.storage, this.type, this.isLandingImage = false});

  @override
  Widget build(BuildContext context) {
    String? imageBaseUrl = isLandingImage ? _decideLandingUrl(storage, type) : _decideBaseUrl(storage, type);
    print('========$type======> $imageBaseUrl');
    return CachedNetworkImage(
      imageUrl: '$imageBaseUrl/$image', height: height, width: width, fit: fit,
      placeholder: (context, url) => Image.asset(placeholder.isNotEmpty ? placeholder : isNotification ? Images.notificationPlaceholder : Images.placeholder, height: height, width: width, fit: fit),
      errorWidget: (context, url, error) => Image.asset(placeholder.isNotEmpty ? placeholder : isNotification ? Images.notificationPlaceholder : Images.placeholder, height: height, width: width, fit: fit),
    );
  }

  String? _decideBaseUrl(Storage? storage, String? type) {

    if(storage != null && storage.value != null && storage.value == 's3') {
      return Get.find<SplashController>().configModel!.s3BaseUrls!.toJson()[type??''];
    }
    return Get.find<SplashController>().configModel!.baseUrls!.toJson()[type??''];
  }

  String? _decideLandingUrl(Storage? storage, String? type) {

    if(storage != null && storage.value != null && storage.value == 's3') {
      return Get.find<SplashController>().landingModel!.s3BaseUrls!.toJson()[type??''];
    }
    return Get.find<SplashController>().landingModel!.baseUrls!.toJson()[type??''];
  }

}

