import 'dart:ui_web' as ui;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:universal_html/html.dart' as html;

class CustomImage extends StatelessWidget {
  final String image;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final bool isNotification;
  final String placeholder;
  final bool isHovered;
  final double? ratio;

  const CustomImage({
    super.key,
    required this.image,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.isNotification = false,
    this.placeholder = '',
    this.isHovered = false,
    this.ratio,
  });

  @override
  Widget build(BuildContext context) {
    String viewType = '';
    if(kIsWeb) {
      viewType = "html-image-${image.hashCode}";

      // if (ui.platformViewRegistry.getRegisteredFactories().contains(imageUrl)) {
      //   return; // ✅ Prevent re-registering the same factory
      // }
      // Register HTML image with error handling
      ui.platformViewRegistry.registerViewFactory(
        viewType,
            (int _) {
          final img = html.ImageElement()
            ..src = image
            ..style.width = '100%'
            ..style.height = '100%'
            ..style.objectFit = 'cover'
            ..style.cursor = 'pointer';

          // Handle image load failure
          img.onError.listen((event) {
            img.src = placeholder.isNotEmpty
                ? placeholder
                : (isNotification ? Images.notificationPlaceholder : Images.placeholder);
          });

          return img;
        },
      );
    }
    return AnimatedScale(
      scale: isHovered ? 1.1 : 1.0, // Scale animation
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: Stack(
        children: [
          kIsWeb
              ? SizedBox(
            height: height, width: width,
            child: AspectRatio(
              aspectRatio: ratio ?? 1,
              child: HtmlElementView(viewType: viewType),
            ),
          )
              : CachedNetworkImage(
            imageUrl: image,
            height: height,
            width: width,
            fit: fit,
            placeholder: (context, url) => Image.asset(
              placeholder.isNotEmpty ? placeholder : (isNotification ? Images.notificationPlaceholder : Images.placeholder),
              height: height, width: width, fit: fit,
            ),
            errorWidget: (context, url, error) => Image.asset(
              placeholder.isNotEmpty ? placeholder : (isNotification ? Images.notificationPlaceholder : Images.placeholder),
              height: height, width: width, fit: fit,
            ),
          ),

          // Ensure click/tap works
          Positioned.fill(
            child: Container(color: Colors.transparent),
          ),
        ],
      ),
    );
  }
}
