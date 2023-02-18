import 'package:flutter/material.dart';

class RippleButton extends StatelessWidget {
  const RippleButton({Key key, @required this.onTap, @required this.radius}) : super(key: key);
  final GestureTapCallback onTap;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return  Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        hoverColor: Colors.transparent,
        radius: radius,
      ),
    );
  }
}
