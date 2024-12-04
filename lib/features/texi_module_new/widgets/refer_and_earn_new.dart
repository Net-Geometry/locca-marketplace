import 'package:flutter/material.dart';
import 'package:sixam_mart/util/styles.dart';

import '../../../util/images.dart';

class ReferAndEarnCard extends StatelessWidget {
  const ReferAndEarnCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade100, width: 1)),
        child: Padding(padding: const EdgeInsets.all(16),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                Text('Refer & Earn', style: robotoBold.copyWith(fontSize: 14),),
                const SizedBox(height: 5),

                Text('Invite friends and family to get the best offers & earn money', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade600)),
                const SizedBox(height: 15),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: const BorderSide(color: Colors.grey, width: 0.01))
                  ),
                  onPressed: () {},
                  child: Text('Invite', style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold)),
                )],
              ),
            ),

            Column(children: [
              Padding(padding: const EdgeInsets.all(8.0),
                child: Image.asset(Images.referIconNew, height: 80, width: 80,
                ),
              )],
            )],
          ),
        ),
      ),
    );
  }
}


