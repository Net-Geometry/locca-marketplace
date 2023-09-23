import 'package:flutter/material.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class ServiceInfoList extends StatefulWidget {
  const ServiceInfoList({Key? key}) : super(key: key);
  @override
  State<ServiceInfoList> createState() => _ServiceInfoListState();
}

class _ServiceInfoListState extends State<ServiceInfoList> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const ScrollPhysics(),
      shrinkWrap: true,
      itemCount: 3,
      itemBuilder: (context, index) {
        return Column(mainAxisAlignment: MainAxisAlignment.center, children: [

            Row(children: [

                Container(
                  height: 14, width: 14,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Theme.of(context).primaryColor),
                ),
                const SizedBox(width: Dimensions.paddingSizeDefault),

                Text("Select the service", style: robotoBold),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall, horizontal: 22.5),
              margin: const EdgeInsets.only(left: 7),
              decoration: BoxDecoration(
                border: index == 3 - 1 ? null : Border(left: BorderSide(width: 1, color: Theme.of(context).disabledColor))),
              child: Text(
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                style: robotoRegular.copyWith(color: Theme.of(context).disabledColor),
                textAlign: TextAlign.justify,
              ),
            ),
          ],
        );
      },
    );
  }
}
