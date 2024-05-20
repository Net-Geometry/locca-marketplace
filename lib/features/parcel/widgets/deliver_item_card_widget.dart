import 'package:flutter/material.dart';
import 'package:sixam_mart/common/models/storage_model.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';

class DeliverItemCardWidget extends StatelessWidget {
  final String image;
  final String itemName;
  final String description;
  final bool isDeliverItem;
  final String? imageBaseUrlType;
  final String? s3Type;
  final Storage? storage;
  final bool isWhyChooseBanner;
  const DeliverItemCardWidget({super.key, required this.image, required this.itemName, required this.description, this.isDeliverItem = false, this.imageBaseUrlType,
    this.storage, this.isWhyChooseBanner = false, this.s3Type});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
      decoration: BoxDecoration(
        color: isDeliverItem ? Theme.of(context).primaryColor.withOpacity(0.05) : Theme.of(context).cardColor.withOpacity(0.5),
        border: Border.all(color: isDeliverItem ? Theme.of(context).primaryColor.withOpacity(0.1) : Theme.of(context).cardColor),
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        isWhyChooseBanner ? CustomImage(
          isBannerImage: true,
          image: image,
          s3Type: s3Type,
          publicType: imageBaseUrlType,
          storage: storage,
          height: 30, width: 30,
        ) : CustomImage(
          image: image,
          type: imageBaseUrlType,
          storage: storage,
          height: 30, width: 30,
        ),
        const SizedBox(width: Dimensions.paddingSizeSmall),

        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: ResponsiveHelper.isDesktop(context) ? MainAxisAlignment.start : MainAxisAlignment.spaceBetween, children: [
            Text(itemName, maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoMedium),
            SizedBox(height: ResponsiveHelper.isDesktop(context) ? Dimensions.paddingSizeSmall : 0),

            Text(
              description,
              maxLines: 2, overflow: TextOverflow.ellipsis,
              style: robotoRegular.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeSmall),
            ),
          ]),
        ),

      ]),
    );
  }
}
