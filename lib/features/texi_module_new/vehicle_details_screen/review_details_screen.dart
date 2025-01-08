import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/custom/star_rating_bar.dart';

import '../../../util/dimensions.dart';
import '../../../util/images.dart';
import '../../../util/styles.dart';

class ReviewDetailsScreen extends StatelessWidget {
  const ReviewDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, size: 16), onPressed: () {}),
        title: Text('ABC Rent A Car', style: robotoMedium.copyWith(fontSize: 16)),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(children: [
          
          //Overall Rating Progress bar
          Container(padding: const EdgeInsets.only(right: Dimensions.paddingSizeDefault, top: Dimensions.paddingSizeDefault, bottom: Dimensions.paddingSizeDefault),
            margin: const EdgeInsets.only(right: Dimensions.paddingSizeLarge, left: Dimensions.paddingSizeLarge, bottom: Dimensions.paddingSizeLarge),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusDefault), border: Border.all(color: Colors.grey.shade100, width: 1.5)),
            child: Row(children: [

              Expanded(flex: 5,
                child: Column(children: [
        
                  Text('Overall Rating', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall)),
        
                  Padding(padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeExtraSmall, top: Dimensions.paddingSizeSmall),
                    child: Text('4.5', style: robotoBold.copyWith(fontSize: 28, color: Theme.of(context).primaryColor)),
                  ),
        
                  Row(mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) => Icon(Icons.star, color: Colors.grey, size: Dimensions.fontSizeSmall)),
                  ),
                  const SizedBox(height: 6),
        
                  RichText(text: TextSpan(children: <TextSpan>[
        
                    TextSpan(text: '200', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeExtraSmall, color: Colors.grey.shade900)),
        
                    TextSpan(text: ' Ratings', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall, color: Colors.grey.shade700))
                  ]))
                ]),
              ),
        
              Padding(padding: const EdgeInsets.only(right: Dimensions.paddingSizeLarge, left: 0),
                child: Container(height: 95, width: 1, color: Colors.grey),
              ),
        
              Expanded(flex: 7, child: StarRatingBar())
            ]),
          ),
          
          //Reviews
          Padding(padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                Column( crossAxisAlignment: CrossAxisAlignment.start, children: [

                  Text('Kristin Watson', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault),),
        
                  Padding(padding: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall, bottom: 7),
                    child: Row(mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) => Icon(Icons.star, color: Colors.grey, size: Dimensions.fontSizeSmall)),
                    ),
                  ),
        
                  Text('03 April 2024', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey.shade700))
                ]),
        
                Container(width: 140,
                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusDefault), border: Border.all(color: Colors.grey.shade200, width: 1)),
                  child: Row(children: [

                    ClipRRect(borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                      child: Image.asset(Images.carToyota, height: Dimensions.paddingSizeExtremeLarge, width: Dimensions.paddingSizeExtremeLarge, fit: BoxFit.cover),
                    ),
                    const SizedBox(width: Dimensions.paddingSizeExtraSmall),
        
                    Expanded(child: Text('Mercedes Benz Sedan SA500', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeExtraSmall), softWrap: true))

                  ]),
                )
              ]),
        
              Padding(padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
                child: Text('This is 💯 one hundred percent the best lip mask duo ever !!! The scent is delicious and it’s so smooth from the scrub & mask ~ This is perfection~ Smells just like honey 🍯 & the packaging is so adorable ~ I’m so very happy with this product',
                  softWrap: true,
                  style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey),
                ),
              ),
        
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [

                Text('See More', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).primaryColor)),
        
                Container(padding: const EdgeInsets.all(2),
                  margin: const EdgeInsets.only(left: Dimensions.paddingSizeSmall),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(50), color: Colors.green.shade50),
                  child: Icon(Icons.keyboard_arrow_down, color: Theme.of(context).primaryColor, size: Dimensions.fontSizeSmall),
                )

              ]),
              const SizedBox(height: Dimensions.paddingSizeSmall),
        
              Container(padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                margin: const EdgeInsets.only(left: 50, bottom: Dimensions.paddingSizeSmall),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusDefault), border: Border.all(color: Colors.grey.shade200, width: 1)),
                child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                    Row(children: [

                      Text('ABC rent a car', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
                      const SizedBox(width: 4),
        
                      Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusSmall), color: Colors.grey.shade100,),
                        child: Text('Edited', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall)),
                      )

                    ]),
        
                    Text('03 April 2024', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey),)
                  ]),
                  const SizedBox(height: Dimensions.paddingSizeSmall),
        
                  Text('This is 💯 one hundred percent the best lip mask duo ever !!! The scent is delicious and it’s so smooth from the scrub & mask ~ This is perfection~ Smells just like honey 🍯 & the packaging is so adorable ~ I’m so very happy with this product',
                    softWrap: true,
                    style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey),
                  )

                ]),
              ),
        
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('See Less', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).primaryColor)),
        
                  Container(padding: const EdgeInsets.all(2),
                    margin: const EdgeInsets.only(left: Dimensions.paddingSizeSmall),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(50), color: Colors.green.shade50),
                    child: Icon(Icons.keyboard_arrow_up, color: Theme.of(context).primaryColor, size: Dimensions.fontSizeSmall),
                  )
                ])
            ]),
          )
        ]),
      ),
    );
  }
}
