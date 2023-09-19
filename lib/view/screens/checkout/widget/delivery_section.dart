import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/order_controller.dart';
import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/data/model/response/address_model.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_dropdown.dart';
import 'package:sixam_mart/view/base/custom_text_field.dart';
import 'package:sixam_mart/view/screens/address/add_address_screen.dart';
import 'package:sixam_mart/view/screens/address/widget/address_widget.dart';
class DeliverySection extends StatelessWidget {
  final OrderController orderController;
  final StoreController storeController;
  final List<AddressModel> address;
  final List<DropdownItem<int>> addressList;
  const DeliverySection({Key? key, required this.orderController, required this.storeController, required this.address, required this.addressList, }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isGuestLoggedIn = Get.find<AuthController>().isGuestLoggedIn();
    bool takeAway = (orderController.orderType == 'take_away');
    bool isDesktop = ResponsiveHelper.isDesktop(context);
    return Column(children: [
      isGuestLoggedIn ? Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withOpacity(0.05), blurRadius: 10)],
        ),
        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical: Dimensions.paddingSizeSmall),
        child: Column(children: [
          Row(children: [
            Image.asset(Images.truck, height: 14, width: 14, color: Theme.of(context).primaryColor),
            const SizedBox(width: Dimensions.paddingSizeSmall),

            Text('delivery_information'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).primaryColor)),
            const Spacer(),

            InkWell(
              onTap: () async {
                var address = await Get.to(() => AddAddressScreen(
                  fromCheckout: true, fromRide: false, zoneId: storeController.store!.zoneId, forGuest: true,
                  address: orderController.guestAddress,
                ));
                print('-----address is : $address');

                if(address != null) {
                  orderController.setGuestAddress(address);
                  orderController.getDistanceInKM(
                    LatLng(double.parse(address.latitude), double.parse(address.longitude)),
                    LatLng(double.parse(storeController.store!.latitude!), double.parse(storeController.store!.longitude!)),
                  );
                }
              },
              child: Image.asset(Images.editDelivery, height: 20, width: 20, color: Theme.of(context).primaryColor),
            ),
          ]),

          Padding(
            padding: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall),
            child: Divider(color: Theme.of(context).disabledColor),
          ),

          orderController.guestAddress == null ? InkWell(
            onTap: (){},
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeLarge),
              child: Column(children: [
                Image.asset(Images.truck, height: 20, width: 20, color: Theme.of(context).disabledColor),
                const SizedBox(height: Dimensions.paddingSizeSmall),

                Text('please_update_your_delivery_info'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).disabledColor)),
              ]),
            ),
          ) : Column(children: [
            const SizedBox(height: Dimensions.paddingSizeExtraSmall),

            Row(children: [
              Icon(Icons.location_on, size: 16, color: Theme.of(context).primaryColor.withOpacity(0.5)),
              const SizedBox(width: Dimensions.paddingSizeSmall),

              Flexible(child: Text(
                orderController.guestAddress!.address!,
                style: robotoRegular, maxLines: 1, overflow: TextOverflow.ellipsis,
              )),
            ]),
            const SizedBox(height: Dimensions.paddingSizeSmall),

            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: Column(children: [
                addressInfo('address_type'.tr, orderController.guestAddress!.addressType!),
                addressInfo('name'.tr, orderController.guestAddress!.contactPersonName!),
                addressInfo('phone'.tr, orderController.guestAddress!.contactPersonNumber!),
              ])),
              Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.start, children: [
                addressInfo('street'.tr, orderController.guestAddress!.streetNumber!),
                addressInfo('house'.tr, orderController.guestAddress!.house!),
                addressInfo('floor'.tr, orderController.guestAddress!.floor!),
              ])),
            ])
          ]),

        ]),
      ) : !takeAway ? Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withOpacity(0.05), blurRadius: 10)],
        ),
        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('deliver_to'.tr, style: robotoMedium),
            TextButton.icon(
              onPressed: () async {
                var address = await Get.toNamed(RouteHelper.getAddAddressRoute(true, false, storeController.store!.zoneId));
                if(address != null) {
                  orderController.getDistanceInKM(
                    LatLng(double.parse(address.latitude), double.parse(address.longitude)),
                    LatLng(double.parse(storeController.store!.latitude!), double.parse(storeController.store!.longitude!)),
                  );
                  orderController.streetNumberController.text = address.streetNumber ?? '';
                  orderController.houseController.text = address.house ?? '';
                  orderController.floorController.text = address.floor ?? '';
                }
              },
              icon: const Icon(Icons.add, size: 20),
              label: Text('add_new'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
            ),
          ]),


          isDesktop ?  Stack(children: [
            Container(
              constraints: const BoxConstraints(minHeight:  90),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                color: Theme.of(context).primaryColor.withOpacity(0.1),
              ),
              child: Container(
                height: 45,
                padding: const EdgeInsets.symmetric(
                  vertical: Dimensions.paddingSizeExtraSmall,
                  horizontal: Dimensions.paddingSizeExtraSmall,
                ),
                child: AddressWidget(
                  address: address[orderController.addressIndex!],
                  fromAddress: false, fromCheckout: true,
                ),
              ),
            ),

            Positioned.fill(
              child: Align(
                alignment: Alignment.centerRight,
                child: PopupMenuButton(
                    position: PopupMenuPosition.under,
                    icon: const Icon(Icons.keyboard_arrow_down),
                    onSelected: (value) {},
                    itemBuilder: (context)  => List.generate(
                        address.length, (index) => PopupMenuItem(
                      child: InkWell(
                        onTap: () {
                          orderController.getDistanceInKM(
                            LatLng(
                              double.parse(address[index].latitude!),
                              double.parse(address[index].longitude!),
                            ),
                            LatLng(double.parse(storeController.store!.latitude!), double.parse(storeController.store!.longitude!)),
                          );
                          orderController.setAddressIndex(index);
                          orderController.streetNumberController.text = address[orderController.addressIndex!].streetNumber ?? '';
                          orderController.houseController.text = address[orderController.addressIndex!].house ?? '';
                          orderController.floorController.text = address[orderController.addressIndex!].floor ?? '';
                          Navigator.pop(context);
                        },
                        child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 20, width: 20,
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: orderController.addressIndex == index ? Theme.of(context).primaryColor : Theme.of(context).disabledColor),
                                ),
                                child: orderController.addressIndex == index ? Container(
                                  height: 15, width: 15,
                                  decoration: BoxDecoration(shape: BoxShape.circle, color: Theme.of(context).primaryColor),
                                ) : const SizedBox(),
                              ),

                              const SizedBox(width: Dimensions.paddingSizeSmall),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(address[index].addressType!.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
                                    const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                                    Text(
                                      address[index].address!, maxLines: 1, overflow: TextOverflow.ellipsis,
                                      style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).disabledColor),
                                    ),
                                  ],
                                ),
                              ),
                            ]
                        ),
                      ),
                    )
                    )
                ),
              ),
            ),
          ]) : Container(
            constraints: BoxConstraints(minHeight: ResponsiveHelper.isDesktop(context) ? 90 : 75),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              color: Theme.of(context).primaryColor.withOpacity(0.1),
            ),
            child: CustomDropdown<int>(

              onChange: (int? value, int index) {
                orderController.getDistanceInKM(
                  LatLng(
                    double.parse(address[index].latitude!),
                    double.parse(address[index].longitude!),
                  ),
                  LatLng(double.parse(storeController.store!.latitude!), double.parse(storeController.store!.longitude!)),
                );
                orderController.setAddressIndex(index);

                orderController.streetNumberController.text = address[orderController.addressIndex!].streetNumber ?? '';
                orderController.houseController.text = address[orderController.addressIndex!].house ?? '';
                orderController.floorController.text = address[orderController.addressIndex!].floor ?? '';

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
              items: addressList,
              child: AddressWidget(
                address: address[orderController.addressIndex!],
                fromAddress: false, fromCheckout: true,
              ),
            ),
          ),
          const SizedBox(height: Dimensions.paddingSizeLarge),

          !isDesktop ? CustomTextField(
            hintText: ' ',
            titleText: 'street_number'.tr,
            inputType: TextInputType.streetAddress,
            focusNode: orderController.streetNode,
            nextFocus: orderController.houseNode,
            controller: orderController.streetNumberController,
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
                    focusNode: orderController.streetNode,
                    nextFocus: orderController.houseNode,
                    controller: orderController.streetNumberController,
                  ),
                ) : const SizedBox(),
                SizedBox(width: isDesktop ? Dimensions.paddingSizeSmall : 0),

                Expanded(
                  child: CustomTextField(
                    showTitle: isDesktop,
                    hintText: ' ',
                    titleText: 'house'.tr,
                    inputType: TextInputType.text,
                    focusNode: orderController.houseNode,
                    nextFocus: orderController.floorNode,
                    controller: orderController.houseController,
                  ),
                ),
                const SizedBox(width: Dimensions.paddingSizeSmall),

                Expanded(
                  child: CustomTextField(
                    showTitle: isDesktop,
                    hintText: ' ',
                    titleText: 'floor'.tr,
                    inputType: TextInputType.text,
                    focusNode: orderController.floorNode,
                    inputAction: TextInputAction.done,
                    controller: orderController.floorController,
                  ),
                ),
                //const SizedBox(height: Dimensions.paddingSizeLarge),
              ]
          ),
          const SizedBox(height: Dimensions.paddingSizeLarge),
        ]),
      ) : const SizedBox(),
    ]);
  }

  Widget addressInfo(String key, String value) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Row(children: [
        Text('$key: ', style: robotoRegular.copyWith(color: Theme.of(Get.context!).disabledColor)),
        Flexible(child: Text(value, style: robotoRegular, maxLines: 1, overflow: TextOverflow.ellipsis)),
      ]),
    );
  }
}
