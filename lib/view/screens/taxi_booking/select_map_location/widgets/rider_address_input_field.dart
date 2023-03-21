import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/location_controller.dart';
import 'package:sixam_mart/controller/rider_controller.dart';
import 'package:sixam_mart/data/model/response/prediction_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
class RiderAddressInputField extends StatelessWidget {
  final bool isFormAddress;
  const RiderAddressInputField({Key key, @required this.isFormAddress}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RiderController>(
      builder: (riderController) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL),
            color: Theme.of(context).cardColor,
          ),
          child: Row(
            children: [
              SizedBox(width: Dimensions.PADDING_SIZE_SMALL),

              isFormAddress ? Image.asset(Images.live_marker, height: 16, width: 16, color: Theme.of(context).primaryColor)
                  : Icon(Icons.location_on_rounded, size: 16, color: Theme.of(context).primaryColor),
              SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL),

              Expanded(
                child: TypeAheadField(
                  textFieldConfiguration: TextFieldConfiguration(
                    controller: isFormAddress ? riderController.formTextEditingController : riderController.toTextEditingController,
                    textInputAction: TextInputAction.search,
                    autofocus: false,
                    textCapitalization: TextCapitalization.words,
                    keyboardType: TextInputType.streetAddress,
                    decoration: InputDecoration(
                      hintText: 'enter_pickup'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(style: BorderStyle.none, width: 0),
                      ),
                      hintStyle: Theme.of(context).textTheme.displayMedium.copyWith(
                        fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor,
                      ),
                      filled: true, fillColor: Theme.of(context).cardColor,
                    ),
                    style: Theme.of(context).textTheme.displayMedium.copyWith(
                      color: Theme.of(context).textTheme.bodyLarge.color, fontSize: Dimensions.fontSizeLarge,
                    ),
                  ),
                  suggestionsCallback: (pattern) async {
                    if(pattern.isNotEmpty){
                      return await Get.find<LocationController>().searchLocation(context, pattern);
                    }else{
                      return null;
                    }
                  },
                  itemBuilder: (context, PredictionModel suggestion) {
                    return Padding(
                      padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
                      child: Row(children: [
                        isFormAddress ? Image.asset(Images.live_marker, height: 16, width: 16, color: Theme.of(context).primaryColor)
                            : Icon(Icons.location_on_rounded, size: 16, color: Theme.of(context).primaryColor),
                        SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL),

                        Expanded(
                          child: Text(suggestion.description, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.displayMedium.copyWith(
                            color: Theme.of(context).textTheme.bodyLarge.color, fontSize: Dimensions.fontSizeLarge,
                          )),
                        ),
                      ]),
                    );
                  },
                  onSuggestionSelected: (PredictionModel suggestion) {
                    riderController.setLocationFromPlace(suggestion.placeId, suggestion.description, isFormAddress);
                  },
                ),
              ),

              (isFormAddress ? riderController.formTextEditingController.text != '' : riderController.toTextEditingController.text != '') ? InkWell(
                onTap: ()=> riderController.clearAddress(isFormAddress),
                child: SizedBox(
                  height: 30, width: 30,
                  child: Icon(Icons.clear, size: 16),
                ),
              ) : SizedBox()

            ],
          ),
        );
      }
    );
  }
}
