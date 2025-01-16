import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../util/styles.dart';

class CheckoutTermsAndCondition extends StatelessWidget {
  const CheckoutTermsAndCondition({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(15.0), topRight: Radius.circular(15.0),),
        ),
        child: Padding(padding: const EdgeInsets.only(top: 10),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
      
            Container(width: 33, height: 4.0,
              decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(23.0),),
            ),
      
            Container(padding: const EdgeInsets.only(right: 10),
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {Get.back();},
                child: Icon(Icons.close, size: 24, color: Colors.grey[300],),
              ),
            ),
      
            Padding(padding: const EdgeInsets.only(bottom: 17, top: 20),
              child: Text('Terms & Conditions', style: robotoMedium.copyWith(fontSize: 16, color: Theme.of(context).primaryColor),),
            ),
            
            Padding(padding: const EdgeInsets.symmetric(horizontal: 24),
              child: RichText(text: TextSpan(children: <TextSpan>[
                  TextSpan(text: 'General\n\n', style: robotoBold.copyWith(fontSize: 12, color: Colors.black)),

                  TextSpan(
                    text: 'This Agreement, including all Exhibit(s), constitutes the entire agreement between the Parties in connection with the'
                        'subject matter hereof and supersedes all agreements, proposals, representations and other understandings, oral \n\n'

                      'or\n\n'

                      'written, of the Parties and any current or subsequent purchase order(s) provided by Affiliate. No alteration ormodification of this Agreement or '
                        'any Exhibits shall be valid unless made in writing and signed by an authorizedAffiliate of each Party. The waiver by either Party of a breach of '
                        'any provision of the Agreement shall not operate\n\n'

                      'or\n\n'

                      'be construed as a waiver of any subsequent breach and any waiver must be in writing and signed by an authorizedAffiliate of the Parties hereto. '
                        'If any provision of this Agreement is held to be invalid or unenforceable, the remainingprovisions shall continue in full force and effect. '
                        'Any notice or other communication required or permitted hereundershall be given in writing to the other Party at the address stated above, or at '
                        'such other address as shall be given byeither Party to the other in writing. Any terms of this Agreement which by their nature extend beyond its '
                        'terminationremain in effect until fulfilled, and apply to respective successors and rightful assignees.\n\n'

                      'Indemnity\n\n'

                      'Regardless of insurance coverage, Renter shall fully indemnify the Owner for any loss, damage, and legal actions,including reasonable attorneys fees'
                        ' that Owner suffers due to Renter’s use of Vehicle during the term of thisAgreement, including but not limited to, damage to the Vehicle, damage to'
                        ' the property of others, injury to Renter,and injury to others. This provision survives the termination of this Agreement.\n\n'

                      'Owner Warranty\n\n'

                      'The Owner represents that to the best of his knowledge and belief that the Vehicle is in sound and safe condition andfree of any known faults or '
                        'defects that would affect its safe operation under normal use.\n\n'

                      'Renter Warranties\n\n'

                      'The Renter agrees that Renter will not (a) use the Vehicle to Vehiclery any passengers other than Renter; (b) allow anyother person to operate the '
                        'Vehicle; (c) operate the Vehicle in violation of any laws or for an illegal purpose and thatif Renter does, Renter is responsible for all associated,'
                        ' tickets, fines, and fees; (d) use the Vehicle to push or towanother vehicle; (e) use the Vehicle for any race or competition; (f) operate the vehicle'
                        ' in a negligent manner\n',
                    style: robotoRegular.copyWith(fontSize: 12 ,color: (Colors.grey.shade600))

                  )
              ])),
            )
          ]),
        ),
      ),
    );
  }
}
