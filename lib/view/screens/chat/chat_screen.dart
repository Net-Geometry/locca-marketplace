
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/chat_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/user_controller.dart';
import 'package:sixam_mart/data/model/response/order_model.dart';
import 'package:sixam_mart/helper/notification_helper.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/menu_drawer.dart';
import 'package:sixam_mart/view/base/not_logged_in_screen.dart';
import 'package:sixam_mart/view/base/web_menu_bar.dart';
import 'package:sixam_mart/view/screens/chat/widget/message_bubble.dart';
import 'package:sixam_mart/view/screens/chat/widget/message_bubble_shimmer.dart';

class ChatScreen extends StatefulWidget {
  final OrderModel orderModel;
  const ChatScreen({Key key, @required this.orderModel}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _inputMessageController = TextEditingController();
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;
  bool _isLoggedIn;
  bool _isFirst = true;

  @override
  void initState() {
    super.initState();

    if(!kIsWeb){
      var androidInitialize = const AndroidInitializationSettings('notification_icon');
      var iOSInitialize = const IOSInitializationSettings();
      var initializationsSettings = InitializationSettings(android: androidInitialize, iOS: iOSInitialize);
      flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
      flutterLocalNotificationsPlugin.initialize(initializationsSettings);

      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        NotificationHelper.showNotification(message, flutterLocalNotificationsPlugin, false);

        Get.find<ChatController>().getMessages(1, widget.orderModel, false);
      });

      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        Get.find<ChatController>().getMessages(1, widget.orderModel, false);
      });
    }

    _isLoggedIn = Get.find<AuthController>().isLoggedIn();

    if(_isLoggedIn){
      if(_isFirst) {

        Get.find<ChatController>().getMessages(1, widget.orderModel, true);
      }else {
        Get.find<ChatController>().getMessages(1, widget.orderModel, false);
        _isFirst = false;
      }
      Get.find<UserController>().getUserInfo();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool _isAdmin = widget.orderModel == null ? true : false;

    return Scaffold(
      endDrawer: MenuDrawer(),
      appBar: ResponsiveHelper.isDesktop(context) ? WebMenuBar() /*PreferredSize(child: WebMenuBar(), preferredSize: Size.fromHeight(120))*/
        : ResponsiveHelper.isMobilePhone() && _isAdmin ? null : AppBar(title: _isAdmin ? Text('${Get.find<SplashController>().configModel.businessName}')
          : Text(widget.orderModel.deliveryMan.fName +' '+ widget.orderModel.deliveryMan.lName), backgroundColor: Theme.of(context).primaryColor,
          actions: <Widget>[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(width: 40,height: 40,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(width: 2,color: Theme.of(context).cardColor),
                    color: Theme.of(context).cardColor),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: CustomImage(
                      image: _isAdmin ? '' : '${Get.find<SplashController>().configModel.baseUrls.deliveryManImageUrl}/${widget.orderModel.deliveryMan.image}',
                  ),
                  /*child: FadeInImage.assetNetwork(
                    fit: BoxFit.cover,
                    placeholder: _isAdmin ? Images.logo : Images.profile_placeholder,
                    image: _isAdmin ? '' : '${Provider.of<SplashProvider>(context, listen: false).baseUrls.deliveryManImageUrl}/${widget.orderModel.deliveryMan.image}',
                    imageErrorBuilder: (c,t,o) => Image.asset(_isAdmin ? Images.app_logo : Images.profile_placeholder,fit: BoxFit.cover,),
                  ),*/
                ),
              ),
            )
          ]),
      body: _isLoggedIn? Center(
        child: Container(
          width: ResponsiveHelper.isDesktop(context) ? Dimensions.WEB_MAX_WIDTH : MediaQuery.of(context).size.width,
          child: Column(children: [

              GetBuilder<ChatController>(builder: (chatController) {
                return Expanded(
                  child: chatController.messageList != null ? chatController.messageList.length > 0 ? ListView.builder(
                      reverse: true,
                      physics: AlwaysScrollableScrollPhysics(),
                      itemCount: chatController.messageList.length,
                      itemBuilder: (context, index){
                        return MessageBubble(messages: chatController.messageList[index], isAdmin: _isAdmin);
                      }):SizedBox():MessageBubbleShimmer(isMe: false),
                );
              }),

              Container(
                color: Theme.of(context).cardColor,
                child: Column(children: [

                    GetBuilder<ChatController>(builder: (chatController) {

                      return chatController.chatImage.length > 0 ? Container(height: 100,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemCount: chatController.chatImage.length,
                          itemBuilder: (BuildContext context, index){
                            return  chatController.chatImage.length > 0?
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Stack(children: [

                                  Container(width: 100, height: 100,
                                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(20))),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.all(Radius.circular(Dimensions.PADDING_SIZE_DEFAULT)),
                                      child: ResponsiveHelper.isWeb()
                                        ? Image.network(
                                        chatController.chatImage[index].path, width: 100, height: 100, fit: BoxFit.cover,
                                      ) : Image.file(
                                        File(chatController.chatImage[index].path), width: 100, height: 100, fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),

                                  Positioned(top:0,right:0,
                                    child: InkWell(
                                      onTap : () => chatController.removeImage(index),
                                      child: Container(
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.all(Radius.circular(Dimensions.PADDING_SIZE_DEFAULT))
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(4.0),
                                            child: Icon(Icons.clear, color: Colors.red, size: 15),
                                          ),
                                      ),
                                    ),
                                  )],
                                ),
                              ) : SizedBox();
                          }),
                      ) : SizedBox();
                    }),

                    Row(children: [

                      InkWell(
                        onTap: () async {
                          Get.find<ChatController>().pickImage(false);
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_DEFAULT),
                          child: Image.asset(Images.image, width: 25, height: 25, color: Theme.of(context).hintColor),
                        ),
                      ),

                      SizedBox(
                        height: 25,
                        child: VerticalDivider(width: 0, thickness: 1, color: Theme.of(context).hintColor),
                      ),
                      SizedBox(width: Dimensions.PADDING_SIZE_DEFAULT),

                      Expanded(
                        child: TextField(
                          inputFormatters: [LengthLimitingTextInputFormatter(Dimensions.MESSAGE_INPUT_LENGTH)],
                          controller: _inputMessageController,
                          textCapitalization: TextCapitalization.sentences,
                          style: robotoRegular,
                          keyboardType: TextInputType.multiline,
                          maxLines: null,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'type_here'.tr,
                            hintStyle: robotoRegular.copyWith(color: Theme.of(context).hintColor, fontSize: Dimensions.fontSizeLarge),
                          ),
                          onSubmitted: (String newText) {
                            if(newText.trim().isNotEmpty && !Get.find<ChatController>().isSendButtonActive) {
                              Get.find<ChatController>().toggleSendButtonActivity();
                            }else if(newText.isEmpty && Get.find<ChatController>().isSendButtonActive) {
                              Get.find<ChatController>().toggleSendButtonActivity();
                            }
                          },
                          onChanged: (String newText) {
                            if(newText.trim().isNotEmpty && !Get.find<ChatController>().isSendButtonActive) {
                              Get.find<ChatController>().toggleSendButtonActivity();
                            }else if(newText.isEmpty && Get.find<ChatController>().isSendButtonActive) {
                              Get.find<ChatController>().toggleSendButtonActivity();
                            }
                          },
                        ),
                      ),

                      InkWell(
                        onTap: () async {
                          if(Get.find<ChatController>().isSendButtonActive){
                            Get.find<ChatController>().sendMessage(_inputMessageController.text, widget.orderModel);
                            _inputMessageController.clear();
                            Get.find<ChatController>().toggleSendButtonActivity();

                          }else{
                            showCustomSnackBar('write_somethings'.tr);
                          }
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_DEFAULT),
                          child: Get.find<ChatController>().isLoading ? SizedBox(
                            width: 25, height: 25,
                            child: CircularProgressIndicator(),
                          ) : Image.asset(
                            Images.send, width: 25, height: 25,
                            color: Get.find<ChatController>().isSendButtonActive ? Theme.of(context).primaryColor : Theme.of(context).hintColor,
                          ),
                        ),
                      ),

                    ]),
                  ],
                ),
              ),
            ],
          ),
        ),
      ) : NotLoggedInScreen(),
    );
  }
}
