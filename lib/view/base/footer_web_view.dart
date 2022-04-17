import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/text_hover.dart';
import 'package:url_launcher/url_launcher.dart';

class FooterView extends StatelessWidget {
  final Widget child;
  final double minHeight;
  final bool visibility;
  const FooterView({Key key, @required this.child, this.minHeight = 0.65, this.visibility = true}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool _visibility = visibility && ResponsiveHelper.isDesktop(context) ;
    TextEditingController _newsLetterController = TextEditingController();
    Color _color = Colors.white;

    return Column(children: [

      ConstrainedBox(
        constraints: BoxConstraints(minHeight: _visibility ? MediaQuery.of(context).size.height * minHeight : MediaQuery.of(context).size.height *0.7) ,
        child: child,
      ),

      _visibility ? Container(
        color: Color(0xFF42514A),
        width: context.width,
        margin: EdgeInsets.only(top: Dimensions.PADDING_SIZE_LARGE),
        child: Center(child: Column(children: [

          SizedBox(
            width: Dimensions.WEB_MAX_WIDTH,
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(flex: 4, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                const SizedBox(height: Dimensions.PADDING_SIZE_LARGE * 2),

                Row(mainAxisAlignment: MainAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  Text(
                    AppConstants.APP_NAME,
                    style: robotoBold.copyWith(fontSize: 45, color: _color),
                  ),
                ]),
                const SizedBox(height: Dimensions.PADDING_SIZE_LARGE),

                Text('news_letter'.tr, style: robotoBold.copyWith(color: _color, fontSize: Dimensions.fontSizeDefault)),
                const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

                Text('subscribe_to_out_new_channel_to_get_latest_updates'.tr, style: robotoRegular.copyWith(color: _color, fontSize: Dimensions.fontSizeSmall)),
                const SizedBox(height: Dimensions.PADDING_SIZE_LARGE),

                Container(
                  width: 400,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 2)],
                  ),
                  child: Row(children: [
                    SizedBox(width: 20),
                    Expanded(child: TextField(
                      controller: _newsLetterController,
                      style: robotoMedium.copyWith(color: Colors.black),
                      decoration: InputDecoration(
                        hintText: 'your_email_address'.tr,
                        hintStyle: robotoRegular.copyWith(color: Colors.grey,fontSize: Dimensions.fontSizeSmall),
                        border: InputBorder.none,
                      ),
                      maxLines: 1,
                    )),
                    InkWell(
                      onTap: (){
                        String email = _newsLetterController.text.trim().toString();
                        print(email);
                        // if (email.isEmpty) {
                        //   showCustomSnackBar(getTranslated('enter_email_address', context), context);
                        // }else if (EmailChecker.isNotValid(email)) {
                        //   showCustomSnackBar(getTranslated('enter_valid_email', context), context);
                        // }else{
                        //   Provider.of<NewsLetterProvider>(context, listen: false).addToNewsLetter(context, email).then((value) {
                        //     _newsLetterController.clear();
                        //   });
                        // }
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 2,vertical: 2),
                        decoration: BoxDecoration(color: Theme.of(context).primaryColor, borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT)),
                        padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                        child: Text('subscribe'.tr, style: robotoRegular.copyWith(color: Colors.white, fontSize: Dimensions.fontSizeDefault)),
                      ),
                    )
                  ],
                  ),
                ),
                const SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

                // const SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_LARGE),

                /*GetBuilder<SplashController>(
                              builder: (splashController) {

                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if(splashController.configModel.socialMediaLink.length != null && splashController.configModel.socialMediaLink.length > 0)  Text(getTranslated('follow_us_on', context), style: rubikRegular.copyWith(color: ColorResources.footerTextColor(context),fontSize: Dimensions.FONT_SIZE_DEFAULT)),
                                    Container(height: 50,
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        shrinkWrap: true,
                                        itemCount: splashController.configModel.socialMediaLink.length,
                                        itemBuilder: (BuildContext context, index){
                                          String name = splashController.configModel.socialMediaLink[index].name;
                                          String icon;
                                          if(name == 'facebook'){
                                            icon = Images.facebook;
                                          }else if(name == 'linkedin'){
                                            icon = Images.linkedin;
                                          } else if(name == 'youtube'){
                                            icon = Images.youtube;
                                          }else if(name == 'twitter'){
                                            icon = Images.twitter;
                                          }else if(name == 'instagram'){
                                            icon = Images.instagram;
                                          }else if(name == 'pinterest'){
                                            icon = Images.pinterest;
                                          }
                                          return  splashController.configModel.socialMediaLink.length > 0 ?
                                          InkWell(
                                            onTap: (){
                                              _launchURL(splashController.configModel.socialMediaLink[index].link);
                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                              child: Image.asset(icon,height: Dimensions.PADDING_SIZE_EXTRA_LARGE,width: Dimensions.PADDING_SIZE_EXTRA_LARGE,fit: BoxFit.contain),
                                            ),
                                          ):SizedBox();

                                        },),
                                    ),
                                  ],
                                );
                              }
                          ),*/

              ],
              )),
              Expanded(flex: 4, child: Column(children: [
                const SizedBox(height: Dimensions.PADDING_SIZE_LARGE * 2),

                Text('download_our_apps'.tr, style: robotoBold.copyWith(color: _color, fontSize: 24)),
                const SizedBox(height: Dimensions.PADDING_SIZE_LARGE),

                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  InkWell(
                    onTap: () => _launchURL(Get.find<SplashController>().configModel.appUrlAndroid ?? ''),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_SMALL),
                      child: Image.asset(Images.landing_google_play, height: 50, fit: BoxFit.contain),
                    ),
                  ),
                  InkWell(
                    onTap: () => _launchURL(Get.find<SplashController>().configModel.appUrlIos ?? ''),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_SMALL),
                      child: Image.asset(Images.landing_app_store, height: 50, fit: BoxFit.contain),
                    ),
                  ),
                ])
              ])) ,

              Expanded(flex: 2, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const SizedBox(height: Dimensions.PADDING_SIZE_LARGE * 2),

                Text('my_account'.tr, style: robotoBold.copyWith(color: _color, fontSize: Dimensions.fontSizeSmall)),
                const SizedBox(height: Dimensions.PADDING_SIZE_LARGE),

                FooterButton(title: 'profile'.tr, route: RouteHelper.getProfileRoute()),
                const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

                FooterButton(title: 'address'.tr, route: RouteHelper.getAddressRoute()),
                const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

                FooterButton(title: 'my_orders'.tr, route: RouteHelper.getOrderRoute()),

              ])),

              Expanded(flex: 2,child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                const SizedBox(height: Dimensions.PADDING_SIZE_LARGE * 2),

                Text('quick_links'.tr, style: robotoBold.copyWith(color: _color, fontSize: Dimensions.fontSizeSmall)),
                const SizedBox(height: Dimensions.PADDING_SIZE_LARGE),

                FooterButton(title: 'contact_us'.tr, route: RouteHelper.getSupportRoute()),
                const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

                FooterButton(title: 'privacy_policy'.tr, route: RouteHelper.getHtmlRoute('privacy-policy')),
                const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

                FooterButton(title: 'terms_and_condition'.tr, route: RouteHelper.getHtmlRoute('terms-and-condition')),
                const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

                FooterButton(title: 'about_us'.tr, route: RouteHelper.getHtmlRoute('about-us')),

              ])),
            ],
            ),
          ),
          Divider(thickness: 0.5, color: Theme.of(context).disabledColor),

          Text('${'copyright'.tr} ', style: robotoRegular.copyWith(color: _color, fontSize: Dimensions.fontSizeDefault)),
          const SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

        ])),
      ) : SizedBox.shrink(),

    ]);
  }

  _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

}

class FooterButton extends StatelessWidget {
  final String title;
  final String route;
  const FooterButton({@required this.title, @required this.route});

  @override
  Widget build(BuildContext context) {
    return TextHover(builder: (hovered) {
      return InkWell(
        hoverColor: Colors.transparent,
        onTap: route.isNotEmpty ? () {
          Get.toNamed(route);
        } : null,
        child: Text(title, style: hovered? robotoMedium.copyWith(color: Theme.of(context).primaryColor)
            : robotoRegular.copyWith(color: Colors.white, fontSize: Dimensions.fontSizeSmall)),
      );
    });
  }
}
