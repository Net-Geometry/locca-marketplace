import 'package:flutter/material.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/view/base/custom_image.dart';

class MiddleSectionMultipleBannerView extends StatelessWidget {
  const MiddleSectionMultipleBannerView ({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: Dimensions.paddingSizeExtremeLarge, bottom: Dimensions.paddingSizeDefault),
      child: GridView.builder(
        itemCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: Dimensions.paddingSizeExtremeLarge,
          mainAxisSpacing: Dimensions.paddingSizeExtremeLarge,
          mainAxisExtent: 230,
        ),
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(Dimensions.radiusDefault)),
              color: Theme.of(context).cardColor,
            ),
            child: const ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(Dimensions.radiusDefault)),
              child: CustomImage(
                image: '',
                fit: BoxFit.cover, height: 230, width: double.infinity,
              ),
            ),
          );
        },
      ),
    );
  }
}
