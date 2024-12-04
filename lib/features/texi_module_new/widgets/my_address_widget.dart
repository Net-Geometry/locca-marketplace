import 'package:flutter/material.dart';
import 'package:sixam_mart/util/styles.dart';

import 'my_address_card.dart';
import '../texi_module_repository/my_address_repository_new.dart';

class MyAddressWidget extends StatelessWidget {
  const MyAddressWidget({super.key});

  @override
  Widget build(BuildContext context) {

    final myAddress = MyAddressRepositoryNew().getAddressNew();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          child: Text("My Address", style: robotoBold.copyWith(fontSize: 14, color: Colors.black),),
        ),

        Padding(padding: const EdgeInsets.only(bottom: 20, right: 16, left: 16),
          child: SizedBox(height: 55,
            child: ListView.builder(padding: const EdgeInsets.only(right: 8),
              scrollDirection: Axis.horizontal,
              itemCount: myAddress.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return Padding(padding: const EdgeInsets.only(right: 8),
                  child: MyAddressCard(myAddressModelNew: myAddress[index]),
                );
              },
            ),
          ),
        )],
    );
  }
}