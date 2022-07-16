import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/user_controller.dart';
import 'package:sixam_mart/data/model/response/chat_model.dart';
import 'package:sixam_mart/helper/date_converter.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/screens/chat/widget/image_dialog.dart';

class MessageBubble extends StatelessWidget {
  final Messages messages;
  final bool isAdmin;
  const MessageBubble({Key key, this.messages, this.isAdmin}) : super(key: key);
  @override
  Widget build(BuildContext context) {

    final _profileProvider = Get.find<UserController>();
    final _baseUrl = Get.find<SplashController>().configModel.baseUrls;

    return !isAdmin ? messages.deliverymanId != null ?
    Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.PADDING_SIZE_SMALL)),
      child: Padding(
        padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          Text(messages.deliverymanId.name ?? '', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeLarge)),
          SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(width: 30, height: 30,
              padding: const EdgeInsets.only(right: Dimensions.PADDING_SIZE_SMALL),
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(width: .5,color: Theme.of(context).hintColor)),
              child: ClipRRect(
                child: CustomImage(
                  image: '${_baseUrl.deliveryManImageUrl}/${messages.deliverymanId.image ?? ''}',
                  fit: BoxFit.cover, width: 40, height: 40,
                ),
                borderRadius: BorderRadius.circular(50.0),
              ),
            ),

            Flexible(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [

                 if(messages.message != null) Flexible(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).secondaryHeaderColor,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                        ),
                      ),
                      child: Container(
                          padding: EdgeInsets.all(messages.message != null ? Dimensions.PADDING_SIZE_DEFAULT : 0),
                          child: Text(messages.message ?? ''),
                      ),
                    ),
                  ),

                if( messages.attachment !=null) SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

                messages.attachment !=null? GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      childAspectRatio: 1,
                      crossAxisCount: ResponsiveHelper.isDesktop(context) ? 8 : 3,
                      crossAxisSpacing: 5
                  ),
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: messages.attachment.length,
                  itemBuilder: (BuildContext context, index){
                    return  messages.attachment.length > 0 ?
                    InkWell(
                      onTap: () => showDialog(context: context, builder: (ctx)  =>  ImageDialog(imageUrl: messages.attachment[index])),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(Dimensions.PADDING_SIZE_EXTRA_SMALL),
                        child: CustomImage(image: '${messages.attachment[index] ?? ''}', height: 100, width: 100, fit: BoxFit.cover),
                      ),
                    ) : SizedBox();
                  }) : SizedBox(),
              ]),
            ),
          ]),
          SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

          Text(
            DateConverter.localDateToIsoStringAMPM(DateTime.parse(messages.createdAt)),
            style: robotoRegular.copyWith(color: Theme.of(context).hintColor, fontSize: Dimensions.fontSizeSmall),
          ),
        ]),
      ),
    )
    : Container(
      margin: const EdgeInsets.symmetric(horizontal:Dimensions.PADDING_SIZE_DEFAULT),
      padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.PADDING_SIZE_SMALL)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [

        Text(
          '${_profileProvider.userInfoModel.fName} ${_profileProvider.userInfoModel.lName}',
          style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeLarge),
        ),
        SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

        Row(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.end, children: [

          Flexible(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.end, children: [

              if(messages.message != null) Flexible(
                child: Container(
                  padding: EdgeInsets.all(messages.message != null ? Dimensions.PADDING_SIZE_DEFAULT : 0),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withOpacity(0.5),
                    borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                    ),
                  ),
                  child: Text(messages.message ?? ''),
                ),
              ),
              messages.attachment != null ? SizedBox(height: Dimensions.PADDING_SIZE_SMALL) : SizedBox(),

              messages.attachment !=null? Directionality(
                textDirection: TextDirection.rtl,
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      childAspectRatio: 1,
                      crossAxisCount: ResponsiveHelper.isDesktop(context) ? 8: 3,
                      crossAxisSpacing: 5
                  ),
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: messages.attachment.length,
                  itemBuilder: (BuildContext context, index){
                    return  (messages.attachment.length !=null  &&  messages.attachment.length > 0) ?
                      InkWell(
                        onTap: () => showDialog(context: context, builder: (ctx)  =>  ImageDialog(imageUrl: messages.attachment[index])),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(5),
                          child: CustomImage(
                            height: 100, width: 100, fit: BoxFit.cover,
                            image: '${messages.attachment[index] ?? ''}',
                          ),
                        ),
                      ) : SizedBox();
                    }),
                  ) : SizedBox(),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              radius: Dimensions.PADDING_SIZE_DEFAULT,
              child: ClipRRect(
                child: CustomImage(
                  fit: BoxFit.cover, width: 40, height: 40,
                  image: '${_baseUrl.customerImageUrl}/${_profileProvider.userInfoModel.image}',
                ),
                borderRadius: BorderRadius.circular(50.0),
              ),
            ),
          ),
        ]),
        SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

        Text(
          DateConverter.localDateToIsoStringAMPM(DateTime.parse(messages.createdAt)),
          style: robotoRegular.copyWith(color: Theme.of(context).hintColor, fontSize: Dimensions.fontSizeSmall),
        ),
      ]),
    )

    //customer to admin
    : Padding(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_DEFAULT, vertical: Dimensions.PADDING_SIZE_EXTRA_SMALL),
      child: (messages.isReply != null && messages.isReply) ?
      Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.PADDING_SIZE_SMALL)),
        child: Padding(
          padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            Text('${Get.find<SplashController>().configModel.businessName}', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeLarge)),
            SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

            Row(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.start, children: [

              ClipRRect(
                child: CustomImage(
                  fit: BoxFit.cover, width: 40, height: 40,
                  image: '${_baseUrl.businessLogoUrl}/${Get.find<SplashController>().configModel.logo}',
                ),
                borderRadius: BorderRadius.circular(20.0),
              ),

              Flexible(
                child: Column(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                    if(messages.reply != null && messages.reply.isNotEmpty)  Flexible(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).secondaryHeaderColor,
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(Dimensions.RADIUS_DEFAULT),
                            topRight: Radius.circular(Dimensions.RADIUS_DEFAULT),
                            bottomLeft: Radius.circular(Dimensions.RADIUS_DEFAULT),
                          ),
                        ),
                        child: Container(
                          padding: EdgeInsets.all(messages.reply != null ? Dimensions.PADDING_SIZE_DEFAULT : 0),
                          child: Text(messages.reply??''),
                        ),
                      ),
                    ),

                    if(messages.reply != null && messages.reply.isNotEmpty) SizedBox(height: 8.0),

                    messages.image != null ? GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          childAspectRatio: 1,
                          crossAxisCount: ResponsiveHelper.isDesktop(context) ? 8 : 3,
                          crossAxisSpacing: 5
                      ),
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: messages.image.length,
                      itemBuilder: (BuildContext context, index){
                        return  messages.image.length > 0 ? Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: InkWell(
                            hoverColor: Colors.transparent,
                            onTap: () => showDialog(context: context, builder: (ctx) => ImageDialog(imageUrl: '${_baseUrl.chatImageUrl}/${messages.image[index]}')),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(Dimensions.PADDING_SIZE_SMALL),
                              child: CustomImage(
                                height: 100, width: 100, fit: BoxFit.cover,
                                image: '${_baseUrl.chatImageUrl}/${messages.image[index] ?? ''}',
                              ),
                            ),
                          ),
                        ) : SizedBox();

                      }) : SizedBox(),
                  ]),
              ),
            ]),
            SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

            Text(
              DateConverter.localDateToIsoStringAMPM(DateTime.parse(messages.createdAt)),
              style: robotoRegular.copyWith(color: Theme.of(context).hintColor, fontSize: Dimensions.fontSizeSmall),
            ),
          ]),
        ),
      )

      : Container(
        padding: const EdgeInsets.symmetric(horizontal:Dimensions.PADDING_SIZE_DEFAULT),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.PADDING_SIZE_SMALL)),
        child: GetBuilder<UserController>(builder: (profileController) {

          return Column(crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${profileController.userInfoModel != null ? profileController.userInfoModel.fName ?? '' : ''} '
                '${profileController.userInfoModel != null ? profileController.userInfoModel.lName ?? '' : ''}',
                style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeLarge),
              ),
              SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

              Row(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.end, children: [

                Flexible(
                  child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.end, children: [

                    (messages.message != null && messages.message.isNotEmpty) ? Flexible(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor.withOpacity(0.5),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(Dimensions.RADIUS_DEFAULT),
                            bottomRight: Radius.circular(Dimensions.RADIUS_DEFAULT),
                            bottomLeft: Radius.circular(Dimensions.RADIUS_DEFAULT),
                          ),
                        ),
                        child: Container(
                          padding: EdgeInsets.all(messages.message != null ? Dimensions.PADDING_SIZE_DEFAULT : 0),
                          child: Text(messages.message??''),
                        ),
                      ),
                    ) : SizedBox(),

                    messages.image != null ? Directionality(
                      textDirection: TextDirection.rtl,
                      child: GridView.builder(
                        reverse: true,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            childAspectRatio: 1,
                            crossAxisCount: ResponsiveHelper.isDesktop(context) ? 8 : 3,
                            crossAxisSpacing: 5
                        ),
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: messages.image.length,
                        itemBuilder: (BuildContext context, index){
                          return  messages.image.length > 0 ?
                          InkWell(
                            onTap: () => showDialog(context: context, builder: (ctx)  =>  ImageDialog(imageUrl: messages.image[index])),
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: Dimensions.PADDING_SIZE_SMALL , right:  0,
                                top: (messages.message != null && messages.message.isNotEmpty) ? Dimensions.PADDING_SIZE_SMALL : 0,                                       ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL),
                                child: CustomImage(
                                  height: 100, width: 100, fit: BoxFit.cover,
                                  image: '${messages.image[index] ?? ''}',
                                ),
                              ),
                            ),
                          ) : SizedBox();
                        }),
                    ) : SizedBox(),
                  ]),
                ),

                Container(width: 40, height: 40,
                  padding: const EdgeInsets.only(left: Dimensions.PADDING_SIZE_SMALL),
                  decoration: BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(Dimensions.PADDING_SIZE_DEFAULT))),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20.0),
                    child: CustomImage(
                      fit: BoxFit.cover, width: 40, height: 40,
                      image: profileController.userInfoModel != null ? '${_baseUrl.customerImageUrl}/${profileController.userInfoModel.image}' : '',
                    ),
                  ),
                ),
              ]),
              SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

              Text(
                DateConverter.localDateToIsoStringAMPM(DateTime.parse(messages.createdAt)),
                style: robotoRegular.copyWith(color: Theme.of(context).hintColor, fontSize: Dimensions.fontSizeSmall),
              ),
              SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

            ]);
        }),
      ),
    );
  }
}
