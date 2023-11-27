import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/localization_controller.dart';
import 'package:sixam_mart/controller/location_controller.dart';
import 'package:sixam_mart/controller/parcel_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/data/model/response/address_model.dart';
import 'package:sixam_mart/data/model/response/zone_response_model.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_dropdown.dart';
import 'package:sixam_mart/view/base/custom_text_field.dart';
import 'package:sixam_mart/view/base/footer_view.dart';
import 'package:sixam_mart/view/screens/address/widget/address_widget.dart';
import 'package:sixam_mart/view/screens/location/pick_map_screen.dart';

class ParcelView extends StatefulWidget {
  final bool isSender ;
  final Widget bottomButton;
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController streetController;
  final TextEditingController houseController;
  final TextEditingController floorController;
  final String? countryDialCode;

  const ParcelView({
    Key? key, required this.isSender, required this.nameController, required this.phoneController,
    required this.streetController, required this.houseController, required this.floorController, required this.bottomButton, required this.countryDialCode,
  }) : super(key: key);

  @override
  State<ParcelView> createState() => _ParcelViewState();
}

class _ParcelViewState extends State<ParcelView> {
  ScrollController scrollController = ScrollController();
  final FocusNode _streetNode = FocusNode();
  final FocusNode _houseNode = FocusNode();
  final FocusNode _floorNode = FocusNode();
  final FocusNode _nameNode = FocusNode();
  final FocusNode _phoneNode = FocusNode();
  String? _countryDialCode;

  @override
  void initState() {
    super.initState();

    _countryDialCode = widget.countryDialCode;

    Get.find<ParcelController>().setCountryCode(_countryDialCode ?? Get.find<LocalizationController>().locale.countryCode!, Get.find<ParcelController>().isSender);
  }

  @override
  void dispose() {
    super.dispose();

    scrollController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    bool isDesktop = ResponsiveHelper.isDesktop(context);

    return SizedBox(width: Dimensions.webMaxWidth, child: GetBuilder<LocationController>(builder: (locationController) {
        return GetBuilder<ParcelController>(builder: (parcelController) {
          List<DropdownItem<int>> senderAddressList = parcelController.getDropdownAddressList(context: context, addressList: locationController.addressList, isSender: true);
          List<DropdownItem<int>> receiverAddressList = parcelController.getDropdownAddressList(context: context, addressList: locationController.addressList, isSender: false);
          List<AddressModel> senderAddress = parcelController.getAddressList(addressList: locationController.addressList, isSender: true);
          List<AddressModel> receiverAddress = parcelController.getAddressList(addressList: locationController.addressList, isSender: false);

          return SingleChildScrollView(
              controller: ScrollController(),
              child: Center(child: FooterView(
                child: SizedBox(width: Dimensions.webMaxWidth, child: Padding(
                  padding: const EdgeInsets.all(0),
                  child: Column(children: [
                    const SizedBox(height: Dimensions.paddingSizeSmall),

                    Container(
                      decoration: BoxDecoration(color: Theme.of(context).cardColor),
                      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                      child: Column(children: [

                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                          Text('pickup_location'.tr, style: robotoMedium),

                          TextButton.icon(
                            onPressed: () async {
                              if(ResponsiveHelper.isDesktop(Get.context)){
                                showGeneralDialog(context: context, pageBuilder: (_,__,___) {
                                  return SizedBox(
                                    height: 300, width: 300,
                                    child: PickMapScreen(fromSignUp: false, canRoute: false, fromAddAddress: false, route:'', onPicked: (AddressModel address) async {

                                      ZoneResponseModel responseModel = await Get.find<LocationController>().getZone(address.latitude.toString(), address.longitude.toString(), false);

                                      AddressModel a = AddressModel(
                                        id: address.id, addressType: address.addressType, contactPersonNumber: address.contactPersonNumber, contactPersonName: address.contactPersonName,
                                        address: address.address, latitude: address.latitude, longitude: address.longitude, zoneId: responseModel.isSuccess ? responseModel.zoneIds[0] : 0,
                                        zoneIds: address.zoneIds, method: address.method, streetNumber: address.streetNumber, house: address.house, floor: address.floor,
                                      );

                                      if(parcelController.isPickedUp!) {
                                        parcelController.setPickupAddress(a, true);
                                      }else {
                                        parcelController.setDestinationAddress(a);
                                      }
                                    }),
                                  );
                                });
                              }else{
                                Get.toNamed(RouteHelper.getPickMapRoute('parcel', false), arguments: PickMapScreen(
                                  fromSignUp: false, fromAddAddress: false, canRoute: false, route: '', onPicked: (AddressModel address) async {

                                  if(parcelController.isPickedUp!) {
                                    ZoneResponseModel responseModel = await Get.find<LocationController>().getZone(address.latitude.toString(), address.longitude.toString(), false);
                                    AddressModel pickupAddress = AddressModel(
                                      id: address.id, addressType: address.addressType, contactPersonNumber: address.contactPersonNumber, contactPersonName: address.contactPersonName,
                                      address: address.address, latitude: address.latitude, longitude: address.longitude, zoneId: responseModel.isSuccess ? responseModel.zoneIds[0] : 0,
                                      zoneIds: responseModel.zoneIds, method: address.method, streetNumber: address.streetNumber, house: address.house, floor: address.floor,
                                    );
                                    parcelController.setPickupAddress(pickupAddress, true);
                                    parcelController.setSenderAddressIndex(0);
                                  }else {
                                    ZoneResponseModel responseModel = await Get.find<LocationController>().getZone(address.latitude.toString(), address.longitude.toString(), false);
                                    AddressModel a = AddressModel(
                                      id: address.id, addressType: address.addressType, contactPersonNumber: address.contactPersonNumber, contactPersonName: address.contactPersonName,
                                      address: address.address, latitude: address.latitude, longitude: address.longitude, zoneId: responseModel.isSuccess ? responseModel.zoneIds[0] : 0,
                                      zoneIds: responseModel.zoneIds, method: address.method, streetNumber: address.streetNumber, house: address.house, floor: address.floor,
                                    );
                                    parcelController.setDestinationAddress(a);
                                    parcelController.setReceiverAddressIndex(0);
                                  }
                                },
                                ));
                              }
                            },
                            icon: const Icon(Icons.add, size: 20),
                            label: Text('add_new'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
                          ),
                        ]),

                        Container(
                          constraints: BoxConstraints(minHeight: ResponsiveHelper.isDesktop(context) ? 90 : 75),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                            color: Theme.of(context).primaryColor.withOpacity(0.1),
                          ),
                          child: CustomDropdown<int>(
                            onChange: (int? value, int index) {

                              if(parcelController.isSender){
                                parcelController.setPickupAddress(senderAddress[index], true);
                                parcelController.setSenderAddressIndex(index);
                                widget.streetController.text = senderAddress[index].streetNumber ?? '';
                                widget.houseController.text = senderAddress[index].house ?? '';
                                widget.floorController.text = senderAddress[index].floor ?? '';
                              }else{
                                parcelController.setDestinationAddress(receiverAddress[index]);
                                parcelController.setReceiverAddressIndex(index);
                                widget.streetController.text = receiverAddress[index].streetNumber ?? '';
                                widget.houseController.text = receiverAddress[index].house ?? '';
                                widget.floorController.text = receiverAddress[index].floor ?? '';
                              }
                            },
                            dropdownButtonStyle: DropdownButtonStyle(
                              height: 45,
                              padding: const EdgeInsets.symmetric(
                                vertical: Dimensions.paddingSizeExtraSmall,
                                horizontal: Dimensions.paddingSizeExtraSmall,
                              ),
                              primaryColor: Theme.of(context).textTheme.bodyLarge!.color,
                            ),
                            dropdownStyle: DropdownStyle(
                              elevation: 10,
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                            ),
                            items: parcelController.isSender ? senderAddressList : receiverAddressList,
                            child: AddressWidget(
                              address: parcelController.isSender ? senderAddress[parcelController.senderAddressIndex!] : receiverAddress[parcelController.receiverAddressIndex!],
                              fromAddress: false, fromCheckout: true,
                            ),
                          ),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeLarge),

                        !isDesktop ? CustomTextField(
                          hintText: ' ',
                          titleText: 'street_number'.tr,
                          inputType: TextInputType.streetAddress,
                          focusNode: _streetNode,
                          nextFocus: _houseNode,
                          controller: widget.streetController,
                        ) : const SizedBox(),
                        SizedBox(height: !isDesktop ? Dimensions.paddingSizeLarge : 0),

                        Row(
                            children: [
                              isDesktop ? Expanded(
                                child: CustomTextField(
                                  showTitle: true,
                                  hintText: ' ',
                                  titleText: 'street_number'.tr,
                                  inputType: TextInputType.streetAddress,
                                  focusNode: _streetNode,
                                  nextFocus: _houseNode,
                                  controller: widget.streetController,
                                ),
                              ) : const SizedBox(),
                              SizedBox(width: isDesktop ? Dimensions.paddingSizeSmall : 0),

                              Expanded(
                                child: CustomTextField(
                                  showTitle: isDesktop,
                                  hintText: ' ',
                                  titleText: 'house'.tr,
                                  inputType: TextInputType.text,
                                  focusNode: _houseNode,
                                  nextFocus: _floorNode,
                                  controller: widget.houseController,
                                ),
                              ),
                              const SizedBox(width: Dimensions.paddingSizeSmall),

                              Expanded(
                                child: CustomTextField(
                                  showTitle: isDesktop,
                                  hintText: ' ',
                                  titleText: 'floor'.tr,
                                  inputType: TextInputType.text,
                                  focusNode: _floorNode,
                                  nextFocus: _nameNode,
                                  controller: widget.floorController,
                                ),
                              ),
                              //const SizedBox(height: Dimensions.paddingSizeLarge),
                            ]
                        ),
                      ]),
                    ),

                    const SizedBox(height: Dimensions.paddingSizeLarge),

                    Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                      ),
                      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const SizedBox(height: Dimensions.paddingSizeSmall),

                        Text(parcelController.isSender ? 'sender_information'.tr : 'receiver_information'.tr, style: robotoMedium),
                        const SizedBox(height: Dimensions.paddingSizeDefault),

                        CustomTextField(
                          showTitle: isDesktop,
                          hintText: ' ',
                          titleText: parcelController.isSender ? 'sender_name'.tr : 'receiver_name'.tr,
                          inputType: TextInputType.name,
                          focusNode: _nameNode,
                          nextFocus: _phoneNode,
                          controller: widget.nameController,
                        ),
                        const SizedBox(height: Dimensions.paddingSizeDefault),

                        // CustomTextField(
                        //   showTitle: isDesktop,
                        //   hintText: ' ',
                        //   titleText: parcelController.isSender ? 'sender_phone_number'.tr : 'receiver_phone_number'.tr,
                        //   inputType: TextInputType.phone,
                        //   focusNode: _phoneNode,
                        //   inputAction: TextInputAction.done,
                        //   controller: widget.phoneController,
                        // ),
                        CustomTextField(
                          titleText: parcelController.isSender ? 'sender_phone_number'.tr : 'receiver_phone_number'.tr,
                          hintText: ' ',
                          controller: widget.phoneController,
                          focusNode: _phoneNode,
                          inputType: TextInputType.phone,
                          inputAction: TextInputAction.done,
                          isPhone: true,
                          showTitle: ResponsiveHelper.isDesktop(context),
                          onCountryChanged: (CountryCode countryCode) {
                            _countryDialCode = countryCode.dialCode;
                            parcelController.setCountryCode(_countryDialCode!, parcelController.isSender);
                          },
                          countryDialCode: _countryDialCode ?? Get.find<LocalizationController>().locale.countryCode,
                        ),
                        const SizedBox(height: Dimensions.paddingSizeDefault),
                      ]),
                    ),

                    ResponsiveHelper.isDesktop(context) ? Padding(
                      padding: EdgeInsets.symmetric(vertical: Dimensions.fontSizeSmall),
                      child: widget.bottomButton,
                    ) : const SizedBox(),

                  ]),
                )),
              )),
            );
            }
          );
      }
    ),
    );
  }
}
