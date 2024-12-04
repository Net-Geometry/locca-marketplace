import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/domain/models/coupons_model_new.dart';
import 'package:sixam_mart/util/styles.dart';
import '../../../util/images.dart';

class CouponCard extends StatelessWidget {
  final CouponsModelNew couponsModelNew;

  const CouponCard({super.key, required this.couponsModelNew});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.only(right: 15),
      child: SizedBox(
        child: Stack(children: [
          Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()..scale(-1.0, 1.0, 1.0),
            child: Container(height: 100, width: 208,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: const DecorationImage(image: AssetImage(Images.couponBgLight), fit: BoxFit.cover,),
              ),
            ),
          ),

            Positioned(top: 0, bottom: 10, left: 15, right: 50,
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                Expanded(
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Text('Code: ', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey)),

                      Text(couponsModelNew.code, style: robotoMedium.copyWith(fontSize: 14, color: Colors.black,), overflow: TextOverflow.ellipsis)],
                    ),
                    const SizedBox(height: 4),

                    Text('${couponsModelNew.discount} discount', style: robotoRegular.copyWith(fontSize: 12, color: Colors.black,), overflow: TextOverflow.ellipsis)],
                  ),
                )],
              ),
            ),

            Positioned(top: 35, right: 22, child: InkWell(
              onTap: (){},
              child: Icon(Icons.copy_rounded, color: Theme.of(context).primaryColor, size: 24,),
              ),
            )],
        ),
      ),
    );
  }
}
