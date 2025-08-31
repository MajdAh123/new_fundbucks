import 'package:app/app/modules/lanuage_controller.dart';
import 'package:app/app/modules/theme_controller.dart';
import 'package:app/app/utils/colors.dart';
import 'package:app/app/utils/functions.dart';
import 'package:app/generated/fonts.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import './snack_Bar_Awesome_widget.dart';
import '../modules/home/controllers/account_controller.dart';

class WalletTypeWidget extends GetView<AccountController> {
  const WalletTypeWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.getIsLoading()
          ? SizedBox()
          : Column(
              children: [
                GetBuilder<LanguageController>(builder: (lancon) {
                  return Container(
                    // height: 52.h,
                    height: 32.h,
                    width: 160.w,
                    margin: EdgeInsets.only(top: 95.h),
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    decoration: BoxDecoration(
                      color: ThemeController.to.getIsDarkMode
                          ? containerColorDarkTheme
                          : containerColorLightTheme.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        Container(
                          // color: Colors.red,
                          child: Obx(
                            () => Image.asset(
                              Functions.getwalletIcon(
                                controller.getPortfolioSelect()!,
                              ),
                              width: 18.w,
                              height: 18.h,
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Get.bottomSheet(Container(
                                height: 350.h,
                                width: Get.width,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 15.w, vertical: 10.h),
                                decoration: BoxDecoration(
                                    color: ThemeController.to.getIsDarkMode
                                        ? containerColorDarkTheme
                                        : containerColorLightTheme,
                                    borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(30))),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    Container(
                                      width: 80.w,
                                      height: 5.h,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          color: Colors.grey[300]),
                                    ),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    Text(
                                      "select_your_wallat".tr,
                                      style: TextStyle(
                                        color: ThemeController.to.getIsDarkMode
                                            ? mainColor
                                            : mainColor,
                                        fontFamily: Get.locale?.languageCode
                                                    .compareTo('ar') ==
                                                0
                                            ? FontFamily.tajawal
                                            : FontFamily.inter,
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 50.h,
                                    ),
                                    ...controller.getPlans().map((e) =>
                                        GestureDetector(
                                          onTap: () {
                                            controller.setPortfolioSelect(
                                                e.enName,
                                                isupdate: true);
                                            Get.back();
                                          },
                                          child: Container(
                                            margin:
                                                EdgeInsets.only(bottom: 5.h),
                                            child: Row(
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Image.asset(
                                                    Functions.getwalletIcon(
                                                        e.name),
                                                    width: 30.w,
                                                    height: 30.h,
                                                    fit: BoxFit.fill,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 10.w,
                                                ),
                                                Text(
                                                  Functions.getTranslate(
                                                    enValue: e.enName!,
                                                    arValue: e.name!,
                                                  ),
                                                  style: TextStyle(
                                                    color: Functions
                                                        .getwalletColor(e
                                                            .name), // <-- dropdown item color
                                                    fontFamily: Get.locale
                                                                ?.languageCode
                                                                .compareTo(
                                                                    'ar') ==
                                                            0
                                                        ? FontFamily.tajawal
                                                        : FontFamily.inter,
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ))
                                  ],
                                ),
                              ));
                            },
                            child: Container(
                                // color: Colors.green,
                                child: Obx(
                              () => Text(
                                Functions.getTranslateWallet(
                                  lan: Get.locale?.languageCode ?? 'en',
                                  arValue: controller.getPortfolioSelect()!,
                                ),
                                style: TextStyle(
                                  //fontFamily: FontFamily.inter,
                                  fontFamily: Get.locale?.languageCode
                                              .compareTo('ar') ==
                                          0
                                      ? FontFamily.tajawal
                                      : FontFamily.inter,
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Functions.getwalletColor(
                                      controller.getPortfolioSelect()!),
                                  // color: Functions.getwalletColor(
                                  //     controller.getPortfolioSelect()!),
                                ),
                              ),
                            )

                                // DropdownButtonHideUnderline(
                                //   child: DropdownButtonFormField<String>(
                                //     // padding: EdgeInsets.symmetric(horizontal: 10.w),
                                //     borderRadius: BorderRadius.circular(13),
                                //     dropdownColor: ThemeController.to.getIsDarkMode
                                //         ? containerColorDarkTheme
                                //         : containerColorLightTheme,

                                //     value: Functions.getTranslateWallet(
                                //       lan: Get.locale?.languageCode ?? 'en',
                                //       arValue: controller.getPortfolioSelect()!,
                                //     ),
                                //     autovalidateMode:
                                //         AutovalidateMode.onUserInteraction,
                                //     // validator: (value) {
                                //     //   if (value?.isEmpty ?? true) {
                                //     //     return 'required_field'.trParams({
                                //     //       'name': 'gender'.tr,
                                //     //     });
                                //     //   }
                                //     //   return null;
                                //     // },
                                //     decoration: InputDecoration(
                                //       isDense: true,

                                //       constraints: BoxConstraints(minHeight: 48.h),
                                //       enabledBorder: UnderlineInputBorder(
                                //         borderSide:
                                //             BorderSide(color: Colors.transparent),
                                //       ),
                                //       focusedBorder: UnderlineInputBorder(
                                //         borderSide:
                                //             BorderSide(color: Colors.transparent),
                                //       ),
                                //       // errorBorder: UnderlineInputBorder(
                                //       //     borderSide: BorderSide(width: 0)),
                                //       // focusedErrorBorder: UnderlineInputBorder(
                                //       //     borderSide: BorderSide(width: 0)),
                                //     ),

                                //     icon: Obx(
                                //       () => Icon(Icons.keyboard_arrow_down_rounded,
                                //           color: Functions.getwalletColor(
                                //               controller.getPortfolioSelect()!)),
                                //     ),
                                //     hint: Text(
                                //       'portfolio'.tr,
                                //       style: TextStyle(
                                //         fontFamily: Get.locale?.languageCode
                                //                     .compareTo('ar') ==
                                //                 0
                                //             ? FontFamily.tajawal
                                //             : FontFamily.inter,
                                //         fontSize: 12.sp,
                                //         fontWeight: FontWeight.w500,
                                //         color: ThemeController.to.getIsDarkMode
                                //             ? unselectedBottomBarItemColorDarkTheme
                                //             : textFieldColor,
                                //       ),
                                //     ),
                                //     style: TextStyle(
                                //       //fontFamily: FontFamily.inter,
                                //       fontFamily: Get.locale?.languageCode
                                //                   .compareTo('ar') ==
                                //               0
                                //           ? FontFamily.tajawal
                                //           : FontFamily.inter,
                                //       fontSize: 13.sp,
                                //       fontWeight: FontWeight.w500,
                                //       color: Functions.getwalletColor(
                                //           controller.getPortfolioSelect()!),
                                //       // color: Functions.getwalletColor(
                                //       //     controller.getPortfolioSelect()!),
                                //     ),
                                //     isDense: true,
                                //     isExpanded: true,
                                //     items: controller
                                //         .getPlans()
                                //         .map(
                                //           (e) => DropdownMenuItem<String>(
                                //             child: Row(
                                //               mainAxisAlignment:
                                //                   MainAxisAlignment.spaceBetween,
                                //               children: [
                                //                 Image.asset(
                                //                   Functions.getwalletIcon(e.name),
                                //                   width: 20.w,
                                //                   height: 20.h,
                                //                   fit: BoxFit.fill,
                                //                 ),
                                //                 Text(
                                //                   Functions.getTranslate(
                                //                     enValue: e.enName!,
                                //                     arValue: e.name!,
                                //                   ),
                                //                   style: TextStyle(
                                //                     color: Functions.getwalletColor(
                                //                         e.name), // <-- dropdown item color
                                //                     fontFamily: Get.locale
                                //                                 ?.languageCode
                                //                                 .compareTo('ar') ==
                                //                             0
                                //                         ? FontFamily.tajawal
                                //                         : FontFamily.inter,
                                //                     fontSize: 13.sp,
                                //                     fontWeight: FontWeight.w500,
                                //                   ),
                                //                 ),
                                //               ],
                                //             ),
                                //             value: Functions.getTranslate(
                                //                 enValue: e.enName!,
                                //                 arValue: e.name!),
                                //           ),
                                //         )
                                //         .toList(),
                                //     // value: controller.getPortfolioSelect(),
                                //     selectedItemBuilder: (context) {
                                //       return controller.getPlans().map((e) {
                                //         final value = Functions.getTranslate(
                                //           enValue: e.enName!,
                                //           arValue: e.name!,
                                //         );
                                //         return Align(
                                //           alignment: Alignment.bottomRight,
                                //           child: Text(
                                //             value,
                                //             style: TextStyle(
                                //               color: Functions.getwalletColor(controller
                                //                   .getPortfolioSelect()!), // SELECTED item color
                                //               fontWeight: FontWeight.bold,
                                //               fontSize: 13.sp,
                                //             ),
                                //           ),
                                //         );
                                //       }).toList();
                                //     },
                                //     onChanged: controller.setPortfolioSelect,
                                //   ),
                                // ),
                                ),
                          ),
                        ),
                        Obx(
                          () => Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Functions.getwalletColor(
                                controller.getPortfolioSelect()!),
                          ),
                        )
                      ],
                    ),
                  );
                }),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Text("capital".tr,
                              style: TextStyle(
                                fontSize: 15.sp,
                                //fontFamily: FontFamily.inter,
                                fontWeight: FontWeight.w500,
                                color: ThemeController.to.getIsDarkMode
                                    ? containerColorLightTheme
                                    : Colors.white,
                              )),
                          SizedBox(height: 4.h),
                          Text(
                            '${Functions.getCurrency(controller.homeController.getUser())}${Functions.moneyFormat(controller.homeController.getUser()!.balance ?? '')}',
                            style: TextStyle(
                              fontSize: 16.sp,
                              //fontFamily: FontFamily.inter,
                              fontWeight: FontWeight.w600,
                              color: ThemeController.to.getIsDarkMode
                                  ? containerColorLightTheme
                                  : Colors.white,
                            ),
                          ),
                        ],
                      ),
                      // Column(
                      //   children: [
                      //     Text("wallet".tr,
                      //         style: TextStyle(
                      //           fontSize: 15.sp,
                      //           //fontFamily: FontFamily.inter,
                      //           fontWeight: FontWeight.w500,
                      //           color: ThemeController.to.getIsDarkMode
                      //               ? containerColorLightTheme
                      //               : Colors.white,
                      //         )),
                      //     SizedBox(height: 4.h),
                      //     Text(
                      //       "145,500.00 \$",
                      //       style: TextStyle(
                      //         fontSize: 16.sp,
                      //         //fontFamily: FontFamily.inter,
                      //         fontWeight: FontWeight.w600,
                      //         color: ThemeController.to.getIsDarkMode
                      //             ? containerColorLightTheme
                      //             : Colors.white,
                      //       ),
                      //     ),
                      //   ],
                      // )
                    ],
                  ),
                )
              ],
            ),
    );
  }
}
