import 'package:flutter/material.dart';
import 'package:skeleton_text/skeleton_text.dart';

class SkeletonEffect extends StatelessWidget {
  SkeletonEffect({
    super.key,
    required this.height,
    required this.width,
    this.isCircular = false,
    this.circleRadius = 0,
    Color? greyColor,
  }) : greyColor = greyColor ?? Colors.grey[300];

  final double height;
  final double width;
  final bool isCircular;
  final double circleRadius;
  final Color? greyColor;
  final List<BoxShadow> shadowList = [
    BoxShadow(color: Colors.grey[300]!, blurRadius: 30, offset: const Offset(0, 10))
  ];

  @override
  Widget build(BuildContext context) {
    return SkeletonAnimation(
      shimmerColor: Colors.grey.withOpacity(0.2),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(isCircular ? circleRadius : 0),
        child: Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            color: greyColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: shadowList,
          ),
        ),
      ),
    );
  }
}
