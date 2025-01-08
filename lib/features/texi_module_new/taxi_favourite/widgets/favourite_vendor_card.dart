import 'package:flutter/material.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/models/taxi_vendor_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';

class FavouriteVendorCard extends StatelessWidget {
  final TaxiVendorModel? provider;
  const FavouriteVendorCard({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: 192,
        margin: const EdgeInsets.only(right: 20, left: 20, top: 10),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            border: Border.all(color: Colors.grey.shade200, width: 1)
        ),
        child: Column(children: [
          SizedBox(
            height: 110,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(Dimensions.radiusDefault), topRight: Radius.circular(Dimensions.radiusDefault)),
                child: CustomImage(image: provider?.coverPhotoFullUrl?? '', fit: BoxFit.cover)
              )
            ),
            Container(
              height: 80, padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                Row(children: [

                  Container(height: 55,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(50), border: Border.all(color: Colors.grey.shade200, width: 1)),
                    child: ClipRRect(borderRadius: BorderRadius.circular(50), child: Image.asset(Images.bmwLogo)),
                  ),
                  const SizedBox(width: 10),

                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                    Padding(padding: const EdgeInsets.only(top:18),
                      child: Text(provider?.name ?? '', style: robotoBold.copyWith(fontSize: 13, color: Colors.grey.shade700)),
                    ),

                    Padding(padding: const EdgeInsets.symmetric(vertical: 7),
                      child: Text(provider?.address ?? '', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey.shade700)),
                    )
                  ])
                ]),

                Icon(Icons.favorite, color: Theme.of(context).primaryColor, size: 24),
              ]),
            ),
          ])
      ),
    );
  }
}
