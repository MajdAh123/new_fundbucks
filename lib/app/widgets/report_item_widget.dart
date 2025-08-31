import 'package:app/app/modules/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
import 'package:intl/intl.dart' as intl;
import 'package:app/app/utils/utils.dart';
import 'package:get/get.dart';

class ReportItemWidget extends StatelessWidget {
  final String notes;
  final double amount;
  final double totalAmount;
  final double returnPercent;
  final double returnValue;
  final String from;
  final String to;
  final String currency;
  final Widget icon;
  final int month;
  final int year;
  const ReportItemWidget({
    Key? key,
    required this.notes,
    required this.amount,
    required this.totalAmount,
    required this.returnPercent,
    required this.returnValue,
    required this.from,
    required this.to,
    required this.icon,
    required this.currency,
    required this.month,
    required this.year,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
        // Container(
        //   width: 343.w,
        //   height: 95.h,
        //   margin: EdgeInsets.only(bottom: 20.h),
        //   padding:
        //       EdgeInsets.only(left: 15.w, right: 15.w, top: 10.h, bottom: 11.h),
        //   decoration: BoxDecoration(
        //     color: ThemeController.to.getIsDarkMode
        //         ? containerColorDarkTheme
        //         : containerColorLightTheme,
        //     borderRadius: BorderRadius.circular(8.r),
        //   ),
        //   child: Stack(
        //     // mainAxisAlignment: MainAxisAlignment.center,
        //     clipBehavior: Clip.none,
        //     children: [
        //       Positioned(
        //         top: -20.h,
        //         left: 0,
        //         right: 0,
        //         child: Center(
        //           child:
        // InvestmentReportNote(
        //             color: ThemeController.to.getIsDarkMode
        //                 ? mainColorDarkTheme
        //                 : mainColor,
        //             text: notes,
        //             textColor: Colors.white,
        //             hPadding: 20,
        //             isTextBold: true,
        //             // borderRadius: ,
        //           ),
        //         ),
        //       ),
        //       Column(
        //         mainAxisAlignment: MainAxisAlignment.center,
        //         children: [
        //           Row(
        //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //             children: [
        //               Text(
        //                 Functions.getAmountReport(amount, currency),
        //                 style: TextStyle(
        //                   fontSize: 13.sp,
        //                   //fontFamily: FontFamily.inter,
        //                   fontWeight: FontWeight.w600,
        //                   color: ThemeController.to.getIsDarkMode
        //                       ? containerColorLightTheme
        //                       : Colors.black,
        //                 ),
        //               ),
        //               Text(
        //                 Functions.getAmountReport(totalAmount, currency),
        //                 style: TextStyle(
        //                   fontSize: 13.sp,
        //                   //fontFamily: FontFamily.inter,
        //                   fontWeight: FontWeight.w600,
        //                   color: ThemeController.to.getIsDarkMode
        //                       ? containerColorLightTheme
        //                       : Colors.black,
        //                 ),
        //               ),
        //             ],
        //           ),
        //           SizedBox(height: 3.h),
        //           Row(
        //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //             children: [
        //               Text(
        //                 from,
        //                 style: TextStyle(
        //                   fontSize: 12.sp,
        //                   //fontFamily: FontFamily.inter,
        //                   fontWeight: FontWeight.w500,
        //                   color: ThemeController.to.getIsDarkMode
        //                       ? unselectedBottomBarItemColorDarkTheme
        //                       : textFieldColor,
        //                 ),
        //               ),
        //               Text(
        //                 to,
        //                 style: TextStyle(
        //                   fontSize: 12.sp,
        //                   //fontFamily: FontFamily.inter,
        //                   fontWeight: FontWeight.w500,
        //                   color: ThemeController.to.getIsDarkMode
        //                       ? unselectedBottomBarItemColorDarkTheme
        //                       : textFieldColor,
        //                 ),
        //               ),
        //             ],
        //           ),
        //           SizedBox(height: 5.h),
        //         ],
        //       ),
        //       Positioned(
        //         bottom: -6.45.h,
        //         left: 0,
        //         right: 0,
        //         child: Center(
        //           child: InvestmentReportNote(
        //             color: returnPercent == 0
        //                 ? greyReportBackground
        //                 : (returnPercent < 0
        //                     ? inActiveReportBackground
        //                     : activeBackgroundColor),
        //             text:
        //                 '( %${getValue(returnPercent)} ) ${Functions.getAmountReport(getValue(returnValue, false), currency)}',
        //             textColor: returnPercent == 0
        //                 ? greyReportText
        //                 : (returnPercent < 0
        //                     ? inActiveReportText
        //                     : activeTextColor),
        //             hPadding: 20,
        //             icon: icon,
        //             // borderRadius: ,
        //           ),
        //         ),
        //       ),
        //     ],
        //   ),
        // );
        Stack(
      children: [
        Container(
          margin:
              EdgeInsets.only(left: 25.w, right: 25.w, bottom: 20.h, top: 20.h),
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: ThemeController.to.getIsDarkMode
                ? containerColorDarkTheme
                : containerColorLightTheme,
            borderRadius: BorderRadius.circular(25.r),
            boxShadow: [
              BoxShadow(
                color: !ThemeController.to.getIsDarkMode
                    ? Colors.black.withOpacity(0.1)
                    : Colors.grey.withOpacity(0.1),
                blurRadius: 2,
                spreadRadius: 1,
                
                offset: Offset(1, 2)
              )
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Container(
                  //   // width: 80.w,
                  //   // height: 30.h,
                  //   padding:
                  //       EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                  //   decoration: BoxDecoration(
                  //     color: Color(0xffDCFCE7),
                  //     borderRadius: BorderRadius.circular(25.r),
                  //     border: Border.all(
                  //       color: Color(0xff00FF58),
                  //       width: 1.5.w,
                  //     ),
                  //   ),
                  //   child: Center(
                  //       child: Text(
                  //     "new_deposit".tr,
                  //     style: TextStyle(
                  //         color: Color.fromARGB(255, 3, 151, 84),
                  //         fontSize: 10.sp,
                  //         fontWeight: FontWeight.w500),
                  //   )),
                  // ),
                  InvestmentReportNote(
                    status: 0,
                    // color: ThemeController.to.getIsDarkMode
                    //     ? mainColorDarkTheme
                    //     : mainColor,
                    // text: notes,
                    // textColor: Colors.white,
                    // hPadding: 20,
                    // isTextBold: true,
                    // borderRadius: ,
                  ),
                  Column(
                    children: [
                      Icon(Icons.arrow_upward,
                          color: Color.fromARGB(255, 2, 236, 127), size: 16),
                      SizedBox(
                        width: 120.w,
                        height: 100.h,
                        child: SfRadialGauge(
                          axes: <RadialAxis>[
                            RadialAxis(
                              minimum: 0,
                              maximum: 100,
                              showLabels: false,
                              showTicks: false,
                              startAngle: 180,
                              endAngle: 0,
                              axisLineStyle: AxisLineStyle(
                                thickness: 0.15,
                                cornerStyle: CornerStyle.bothFlat,
                                color:ThemeController.to.getIsDarkMode?Color.fromARGB(255, 82, 87, 98): Colors.grey[100],
                                thicknessUnit: GaugeSizeUnit.factor,
                              ),
                              pointers: <GaugePointer>[
                                RangePointer(
                                  value: returnPercent,
                                  width: 0.15,
                                  sizeUnit: GaugeSizeUnit.factor,
                                  gradient: SweepGradient(
                                    colors: [
                                      Color(0xff23B371),
                                      Color(0xff47FFAA)
                                    ],
                                  ),
                                  cornerStyle: CornerStyle.bothCurve,
                                ),
                              ],
                              annotations: <GaugeAnnotation>[
                                GaugeAnnotation(
                                  widget: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '${getValue(returnPercent)}%',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color:
                                              Color.fromARGB(255, 2, 236, 127),
                                        ),
                                      ),
                                      Text(
                                        "${Functions.getAmountReport(getValue(returnValue, false), currency)}",
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xff23B371),
                                        ),
                                      ),
                                    ],
                                  ),
                                  angle: 90,
                                  positionFactor: 0.1,
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 80.w),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        Functions.getAmountReport(amount, currency),
                        style: TextStyle(
                          fontSize: 13.sp,
                          //fontFamily: FontFamily.inter,
                          fontWeight: FontWeight.w600,
                          color: ThemeController.to.getIsDarkMode
                              ? containerColorLightTheme
                              : Colors.black,
                        ),
                      ),
                      Text(
                        Functions.getAmountReport(totalAmount, currency),
                        style: TextStyle(
                          fontSize: 13.sp,
                          //fontFamily: FontFamily.inter,
                          fontWeight: FontWeight.w600,
                          color: ThemeController.to.getIsDarkMode
                              ? containerColorLightTheme
                              : Colors.black,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        from,
                        style: TextStyle(
                          fontSize: 12.sp,
                          //fontFamily: FontFamily.inter,
                          fontWeight: FontWeight.w500,
                          color: ThemeController.to.getIsDarkMode
                              ? unselectedBottomBarItemColorDarkTheme
                              : textFieldColor,
                        ),
                      ),
                      Text(
                        to,
                        style: TextStyle(
                          fontSize: 12.sp,
                          //fontFamily: FontFamily.inter,
                          fontWeight: FontWeight.w500,
                          color: ThemeController.to.getIsDarkMode
                              ? unselectedBottomBarItemColorDarkTheme
                              : textFieldColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5.h),
                ],
              ),
            ],
          ),
        ),
        Positioned(
          top: 0.h,
          right: 30.w,
          child: Stack(
            children: [
              Image.asset(
                "assets/images/png/badg.png",
                width: 50.w,
              ),
              Positioned(
                bottom: 30.h,
                left: 18.w,
                child: Column(
                  children: [
                    Text(
                      intl.DateFormat('MMM')
                          .format(DateTime(year, month))
                          .toUpperCase(),
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "2024",
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        )
      ],
    );
  }

  dynamic getValue(double value, [bool returnAsString = true]) {
    if (value < 0) {
      return returnAsString ? (value * -1).toStringAsFixed(2) : value * -1;
    } else if (value == 0) {
      return returnAsString ? '00.00' : 00.00;
    }
    return returnAsString ? value.toStringAsFixed(2) : value;
  }
}

class InvestmentReportNote extends StatelessWidget {
  // final Color color;
  // final Color textColor;
  // final String text;
  // final double borderRadius;
  // final double hPadding;
  // final double vPadding;
  // final bool isTextBold;
  // final Widget icon;
  final int status;
  const InvestmentReportNote({
    Key? key,
    // required this.color,
    // required this.textColor,
    // required this.text,
    // this.borderRadius = 17,
    // this.hPadding = 10,
    // this.vPadding = 4,
    // this.isTextBold = false,
    // this.icon = const SizedBox(),
    this.status = 0, // 0: new, 1: active, 2: inactive
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return [
      SizedBox(
        width: 80.w,
      ),
      Container(
        // width: 80.w,
        // height: 30.h,
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
        decoration: BoxDecoration(
          color: Color(0xffDCFCE7),
          borderRadius: BorderRadius.circular(25.r),
          border: Border.all(
            color: Color(0xff00FF58),
            width: 1.5.w,
          ),
        ),
        child: Center(
            child: Text(
          "new_deposit".tr,
          style: TextStyle(
              color: Color.fromARGB(255, 3, 151, 84),
              fontSize: 10.sp,
              fontWeight: FontWeight.w500),
        )),
      ),
      Container(
        // width: 80.w,
        // height: 30.h,
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
        decoration: BoxDecoration(
          color: Color(0xffF7B707),
          borderRadius: BorderRadius.circular(25.r),
          border: Border.all(
            color: Color(0xffFC6100),
            width: 1.5.w,
          ),
        ),
        child: Center(
            child: Text(
          "early_withdrawal".tr,
          style: TextStyle(
              color: Color(0xffFC6100),
              fontSize: 10.sp,
              fontWeight: FontWeight.w500),
        )),
      )
    ][status];
    // Directionality(
    //   textDirection: TextDirection.rtl,
    //   child:
    // Container(
    //   padding:
    //       EdgeInsets.symmetric(horizontal: hPadding.w, vertical: vPadding.h),
    //   decoration: BoxDecoration(
    //     borderRadius: BorderRadius.circular(borderRadius.r),
    //     color: color,
    //   ),
    //   child: Row(
    //     mainAxisAlignment: MainAxisAlignment.center,
    //     crossAxisAlignment: CrossAxisAlignment.center,
    //     mainAxisSize: MainAxisSize.min,
    //     children: [
    //       Container(
    //         margin: EdgeInsets.only(top: 3.h),
    //         child: Text(
    //           text,
    //           style: TextStyle(
    //             fontSize: 11.sp,
    //             fontWeight: isTextBold ? FontWeight.w600 : FontWeight.w500,
    //             color: textColor,
    //           ),
    //           textAlign: TextAlign.center,
    //         ),
    //       ),
    //       if (icon != SizedBox()) ...[
    //         SizedBox(width: 4.w),
    //         icon,
    //       ]
    //     ],
    //   ),
    // ),
    // );
  }
}
