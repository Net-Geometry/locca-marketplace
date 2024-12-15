import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_common/get_reset.dart';
import 'coupon_card.dart';
import 'headers_new.dart';
import '../texi_module_repository/coupons_repository_new.dart';

class CouponWidget extends StatelessWidget {
  const CouponWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final coupons = CouponsRepositoryNew().getCoupons();

    return Container(
      color: const Color(0xFFF6F6F6),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: HeadersNew(title: 'coupons'.tr, onSeeAllPressed: (){}),
        ),

        SizedBox(height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: coupons.length,
            padding: const EdgeInsets.only(left: 16),
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              return CouponCard(couponsModelNew: coupons[index]);
            },
          ),
        )],
      ),
    );
  }
}
