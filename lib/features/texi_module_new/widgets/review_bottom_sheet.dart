import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/custom/taxi_common_button.dart';

import '../../../util/images.dart';
import '../../../util/styles.dart';

class ReviewBottomSheet extends StatelessWidget {
  const ReviewBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(

      constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.7,
          minHeight: MediaQuery.of(context).size.height * 0.7
      ),
      child: Column(children: [
        Flexible(child: SingleChildScrollView(
          child: Column(children: [

            Padding(padding: const EdgeInsets.only(top: 10, left: 17, right: 17),
              child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [

                Container(width: 33, height: 4.0,
                  decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(23.0),),
                ),

                Container(alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {Get.back();},
                    child: Icon(Icons.close, size: 24, color: Colors.grey[300],),
                  ),
                ),
                          // Title
                Text('How was your Trip?', style: robotoMedium.copyWith(fontSize: 16)),

                Padding(padding: const EdgeInsets.only(top: 5, bottom: 42),
                    child: Text('Give us your valuable review', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade700)),
                ),

                Container(height: 80,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),),
                  child: ClipRRect(borderRadius: BorderRadius.circular(10),
                    child: Image.asset(Images.carToyota, fit: BoxFit.cover,),
                  ),
                ),

                Padding(padding: const EdgeInsets.only(top: 10, bottom: 8),
                  child: Text('Mahindra XUV700 AX7', style: robotoMedium.copyWith(fontSize: 14)),
                ),

                Text('License No: GHA-10-2345', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade700)),
                const SizedBox(height: 30),

                Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) => Icon(Icons.star, color: Theme.of(context).primaryColor, size: 26,)),
                ),
                const SizedBox(height: 4),

                Text('Good!', style: robotoMedium.copyWith(fontSize: 11),),

                Padding(padding: const EdgeInsets.only(right: 20, left: 20, top: 35, bottom: 18),
                  child: TextField(maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'Type Here',
                      hintStyle: robotoRegular.copyWith (color: Colors.grey[400], fontSize: 14,),
                      filled: true,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(color: Color(0xff039d5533), width: 1,),
                      ),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(color: Colors.grey[300]!, width: 1,),
                      ),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(color: Colors.grey[400]!, width: 1.5,),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 13,),
                    ),
                  ),
                )
              ]),
              )
          ]),
        )),

        //Buttons
        Padding(padding: const EdgeInsets.all(16),
          child: Column(children: [

            TaxiCommonButton(label: 'Submit & Next', color: Theme.of(context).primaryColor, onPressed: () {}),

            TextButton(
                onPressed: (){},
                child: Text('Skip for Now', style: robotoMedium.copyWith(color: Theme.of(context).primaryColor, fontSize: 14))
            ),

            TaxiCommonButton(label: 'Submit', color: Theme.of(context).primaryColor, onPressed: () { }),

            TextButton(
                onPressed: (){},
                child: Text('Cancel', style: robotoMedium.copyWith(color: Theme.of(context).primaryColor, fontSize: 14))
            ),

          ]),
        ),
      ]),
    );
  }
}
