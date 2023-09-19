import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';


class VisitAgainCard extends StatelessWidget {
  final int index;
  const VisitAgainCard({Key? key, required this.index}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(builder: (splashController) {
      bool isPharmacy = splashController.module != null && splashController.module!.moduleType.toString() == 'pharmacy';
      bool isFood = splashController.module != null && splashController.module!.moduleType.toString() == 'food';

      return Stack(children: [
        Container(
          height: 150, width: double.infinity,
          margin: const EdgeInsets.only(top: Dimensions.paddingSizeLarge),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              color: Theme.of(context).cardColor,
              border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.2), width: 2)
          ),
          child:  Padding(
            padding: const EdgeInsets.only(top: 40, bottom: Dimensions.paddingSizeSmall),
            child: Column(crossAxisAlignment: CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

              Text("Grocery Store", style: robotoBold),

              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                Text("4.5", style: robotoRegular),
                const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                Text("(25+)", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
              ],
              ),

              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.storefront_outlined, size: 20, color: Theme.of(context).disabledColor),
                const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                SizedBox(
                  width: 200,
                  child: Text("3517 W. Gray St. Utica, Pennsylvania 57867",
                      overflow: TextOverflow.ellipsis, maxLines: 1,
                      style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),
                ),
              ],
              ),

              Container(
                alignment: Alignment.center,
                height: 25, width: 200,
                child: ListView.builder(
                  itemCount: 4,
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: Dimensions.paddingSizeExtraSmall),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular((isPharmacy || isFood) ? 100 : Dimensions.radiusSmall),
                        child: Image.network('https://picsum.photos/200/300?random=$index', fit: BoxFit.cover, height: 25, width: 25,),
                      ),
                    );
                  },
                ),
              ),
            ],
            ),
          ),
        ),

        Align(
          alignment: Alignment.topCenter,
          child: Container(
            height: 54, width: 54,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              color: Theme.of(context).cardColor,
              border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.2), width: 2),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              child: Image.network('https://picsum.photos/200/300?random=$index', fit: BoxFit.cover, height: 54, width: 54),
            ),
          ),
        ),

        Positioned(
          top: 30, right: 10,
          child: InkWell(
              onTap: (){},
              child: Icon(Icons.favorite_border, size: 20, color: Theme.of(context).disabledColor),),
        ),
      ],
      );
    });
  }
}
