import 'package:flutter/material.dart';
import 'package:sixam_mart/controller/parcel_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class ServiceInfoList extends StatelessWidget {
  final ParcelController parcelController;
  const ServiceInfoList({Key? key, required this.parcelController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return parcelController.videoContentDetails != null ? ListView.builder(
      physics: const ScrollPhysics(),
      shrinkWrap: true,
      itemCount: parcelController.videoContentDetails!.bannerContents!.length,
      itemBuilder: (context, index) {
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          Row(children: [
            Container(
              height: 14, width: 14,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(width: Dimensions.paddingSizeDefault),

            Text(parcelController.videoContentDetails!.bannerContents![index].key!, style: robotoBold),
          ]),

          Container(
            padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall, horizontal: 22.5),
            margin: const EdgeInsets.only(left: 7),
            decoration: BoxDecoration(
              border: index == parcelController.videoContentDetails!.bannerContents!.length - 1 ? null : Border(left: BorderSide(width: 1, color: Theme.of(context).disabledColor))),
            child: Text(
              parcelController.videoContentDetails!.bannerContents![index].value!,
              style: robotoRegular.copyWith(color: Theme.of(context).disabledColor),
              textAlign: TextAlign.justify,
            ),
          ),
        ]);
      },
    ) : const SizedBox();
  }
}
