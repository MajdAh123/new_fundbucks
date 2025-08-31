import 'package:app/app/modules/theme_controller.dart';
import 'package:app/app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AnimatedImagePosition extends StatefulWidget {
  final String imagePath;
  final double targetTop;
  final Duration duration;
  final bool animateFromTop; // true = top, false = bottom
  final EdgeInsets padding;
  final double width;
  final void Function()? onTap;
  const AnimatedImagePosition({
    required this.imagePath,
    required this.targetTop,
    this.duration = const Duration(milliseconds: 800),
    this.animateFromTop = true,
    this.padding = const EdgeInsets.all(20.0),
    required this.width,
    this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  _AnimatedImagePositionState createState() => _AnimatedImagePositionState();
}

class _AnimatedImagePositionState extends State<AnimatedImagePosition> {
  late double _topPosition;

  @override
  void initState() {
    super.initState();

    // Set initial top based on direction
    _topPosition = widget.animateFromTop ? -200 : 1000;

    Future.delayed(Duration(milliseconds: 300), () {
      setState(() {
        _topPosition = widget.targetTop;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: widget.duration,
      curve: Curves.easeOut,
      top: _topPosition,
      left: 0,
      right: 0,
      child: Padding(
        padding: widget.padding,
        child: Stack(
          children: [
            Image.asset(
              widget.imagePath,
              width: widget.width,
            ),
            Positioned.fill(
              child: InkWell(
                onTap:widget.onTap,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Container(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    !widget.animateFromTop
                                        ? "withdraw".tr
                                        : "deposit".tr,
                                    style: TextStyle(
                                      fontSize: 19,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                    textAlign: TextAlign.start,
                                  ),
                                  Text(
                                    !widget.animateFromTop
                                        ? "Withdraw your money from your account easily."
                                            .tr
                                        : "Deposit your money safely and easily."
                                            .tr,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                    textAlign:  Get.locale?.languageCode.compareTo('ar') == 0? TextAlign.start:TextAlign.left
                                  )
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 80.w,
                            child: Icon(
                                widget.animateFromTop
                                    ? Icons.keyboard_double_arrow_down_outlined
                                    : Icons.keyboard_double_arrow_up_outlined,
                                color: Colors.white,
                                size: 30.sp),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

}




class AnimatedImagePositionContactUs extends StatefulWidget {
  final String imagePath;
  final double targetTop;
  final Duration duration;
  final bool animateFromTop; // true = top, false = bottom
  final EdgeInsets padding;
  final double width;
  final void Function()? onTap;
  const AnimatedImagePositionContactUs({
    required this.imagePath,
    required this.targetTop,
    this.duration = const Duration(milliseconds: 800),
    this.animateFromTop = true,
    this.padding = const EdgeInsets.all(20.0),
    required this.width,
    this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  _AnimatedImagePositionContactUsState createState() => _AnimatedImagePositionContactUsState();
}

class _AnimatedImagePositionContactUsState extends State<AnimatedImagePositionContactUs> {
  late double _topPosition;

  @override
  void initState() {
    super.initState();

    // Set initial top based on direction
    _topPosition = widget.animateFromTop ? -200 : 1000;

    Future.delayed(Duration(milliseconds: 300), () {
      setState(() {
        _topPosition = widget.targetTop;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: widget.duration,
      curve: Curves.easeOut,
      top: _topPosition,
      left: 0,
      right: 0,
      child: Padding(
        padding: widget.padding,
        child: Container(
          decoration: BoxDecoration(
            color: mainColor,
            borderRadius: BorderRadius.circular(30)
          ),
          height:180,
          child: Stack(
            children: [
              Positioned(
                right: 10,
                child: Image.asset(
                  widget.imagePath,
                  width: 180,
                ),
              ),
              Positioned.fill(
                child: InkWell(
                  onTap: widget.onTap,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "reports_tickets".tr,
                                      style: TextStyle(
                                        fontSize: 19,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                      textAlign:Get.locale?.languageCode.compareTo('ar') == 0? TextAlign.start:TextAlign.left,
                                    ),
                                    Text(
                                     "support_desc".tr,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                      textAlign: Get.locale?.languageCode.compareTo('ar') == 0? TextAlign.start:TextAlign.left,
                                    )
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 80.w,
                              child: Icon(
                                Get.locale?.languageCode.compareTo('ar') == 0?   Icons.keyboard_double_arrow_left_outlined:Icons.keyboard_double_arrow_right_outlined,
                                  color: Colors.white,
                                  size: 30.sp),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
