import 'package:app/app/data/models/models.dart';
import 'package:app/app/modules/home/controllers/account_controller.dart';
import 'package:app/app/modules/home/controllers/contact_controller.dart';
import 'package:app/app/modules/home/controllers/operation_controller.dart';
import 'package:app/app/modules/home/views/operation_page_view.dart';
import 'package:app/app/modules/theme_controller.dart';
import 'package:app/app/utils/utils.dart';
import 'package:app/app/widgets/widgets.dart';
import 'package:app/generated/generated.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class WithdrawFormWidget extends GetView<OperationController> {
  const WithdrawFormWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          SizedBox(
            height: 230.h,
          ),
          GestureDetector(
            onTap: () => Get.toNamed('/edit-profile', arguments: [true]),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 20.w),
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 255, 233, 208),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: ThemeController.to.getIsDarkMode
                        ? Colors.white.withOpacity(0.2)
                        : Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(children: [
                Image.asset("assets/images/png/bank.png",
                    width: 35.w, height: 35.h),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    "edit_bank".tr,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                      color: orangeColor,
                    ),
                  ),
                ),
                Image.asset("assets/images/png/Edit.png",
                    width: 25.w, height: 25.h),
                SizedBox(
                  width: 10.w,
                )
              ]),
            ),
          ),
          SizedBox(
            height: 15.h,
          ),
          Obx(
            () => controller.getWithdrawelAbality()
                ? SizedBox()
                : Container(
                    margin: EdgeInsets.symmetric(horizontal: 20.w),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(color: orangeColor)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "cannot_withdraw".tr,
                              style: TextStyle(
                                  color: ThemeController.to.getIsDarkMode
                                      ? Colors.grey
                                      : Colors.black),
                            ),
                            Icon(
                              Icons.warning_rounded,
                              color: orangeColor,
                              size: 30,
                            )
                          ],
                        ),
                        Text(
                          "you_have_active_trade".tr,
                          style: TextStyle(color: orangeColor, fontSize: 13),
                        )
                      ],
                    ),
                  ),
          ),
          SizedBox(
            height: 15.h,
          ),
          if(controller.getIsAmountNotAval())
          Container(
            padding: const EdgeInsets.all(15),
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: Colors.red),
            ),
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                ),
                children: [
                  TextSpan(
                    text:
                        "amount_not_avalible".tr,
                  ),
                  TextSpan(
                    text: "open_ticket".tr,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.bold,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                      controller.setCurrentIndex(5);
                      Get.find<ContactController>().titleTextEditingController.value.text="طلب تصفية المحفظة";
                      Get.find<ContactController>().descriptionTextEditingController.value.text='''مرحبًا،
أرجو منكم القيام بتصفية المحفظة الخاصة بحسابي، كي أتمكن من سحب كامل المبلغ المتاح.

شكرًا لتعاونكم.''';
                        // 👉 put your navigation or link open logic here
                        print("Open Ticket clicked");
                        // Example: Get.to(OpenTicketPage()); or launchUrl(...)
                      },
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 15.h,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20.w),
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.r),
                color: ThemeController.to.getIsDarkMode
                    ? containerColorDarkTheme
                    : containerColorLightTheme,
                boxShadow: [
                  BoxShadow(
                      blurRadius: 2,
                      spreadRadius: 1,
                      offset: Offset(0, 2),
                      color: ThemeController.to.getIsDarkMode
                          ? Colors.white.withOpacity(.2)
                          : Colors.black.withOpacity(.2))
                ]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10.h,
                ),
                Text(
                  "transaction_details".tr,
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: ThemeController.to.getIsDarkMode
                          ? Colors.grey
                          : Colors.black),
                  textAlign: TextAlign.start,
                ),
                SizedBox(
                  height: 10.h,
                ),
                TextFormField(
                  controller:
                      controller.withdrawBankTextEditingController.value,
                  cursorColor: mainColor,
                  readOnly: true,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeController.to.getIsDarkMode
                        ? unselectedBottomBarItemColorDarkTheme
                        : unselectedBottomBarItemColorLightTheme,
                  ),
                  validator: (value) {
                    if (value == null) {
                      return 'required_field'.trParams({
                        'name': 'select_bank'.tr,
                      });
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    errorMaxLines: 2,
                    hintText: controller.getBankNameChoice(),
                    filled: true,
                    fillColor: ThemeController.to.getIsDarkMode
                        ? containerColorDarkTheme
                        : containerColorLightTheme,
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide(
                        color: strokeColor,
                        width: 1.0,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide(
                        color: ThemeController.to.getIsDarkMode
                            ? greyColor.withOpacity(.39)
                            : strokeColor,
                        width: 1.0,
                      ),
                    ),
                    hintStyle: TextStyle(
                      //fontFamily: FontFamily.inter,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: controller.checkIfBankingDetailsExists()
                          ? (ThemeController.to.getIsDarkMode
                              ? unselectedBottomBarItemColorDarkTheme
                              : Colors.black)
                          : (ThemeController.to.getIsDarkMode
                              ? bottomBarItemColorDarkTheme
                              : secondaryColor),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide(
                        color: strokeColor,
                        width: 1.0,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15.h),
                TextFormField(
                  controller:
                      controller.withdrawAmountTextEditingController.value,
                  cursorColor: mainColor,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: false,
                  ),
                  inputFormatters: [
                    DigitPersianFormatter(),
                  ],
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeController.to.getIsDarkMode
                        ? unselectedBottomBarItemColorDarkTheme
                        : unselectedBottomBarItemColorLightTheme,
                  ),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'required_field'.trParams({
                        'name': 'amount'.tr,
                      });
                    }
                    double? parsedValue = double.tryParse(value!);
                    if (parsedValue == null) {
                      return 'required_field'.trParams({
                        'name': 'amount'.tr,
                      });
                    }
                    if (controller.checkWithdrawAmount()) {
                      return 'withdraw_max_amount'.tr;
                    }

                    // withdraw_max_amount
                    return null;
                  },
                  readOnly: !controller.getWithdrawelAbality(),

                   onChanged: (value) {
                    controller.setIsAmountNotAval(controller.checkWithdrawAmount());
                  },
                  decoration: InputDecoration(
                    errorText: controller.withdrawAmountError.value.isEmpty
                        ? null
                        : controller.withdrawAmountError.value,
                    errorMaxLines: 2,
                    hintText: 'amount'.tr,
                    filled: true,
                    fillColor: ThemeController.to.getIsDarkMode
                        ? containerColorDarkTheme
                        : containerColorLightTheme,
                    // fillColor: Colors.white,
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide(
                        color: strokeColor,
                        width: 1.0,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide(
                        color: ThemeController.to.getIsDarkMode
                            ? greyColor.withOpacity(.39)
                            : strokeColor,
                        width: 1.0,
                      ),
                    ),
                    hintStyle: TextStyle(
                      //fontFamily: FontFamily.inter,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide(
                        color: strokeColor,
                        width: 1.0,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15.h),
                Container(
                  // height: 52.h,
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: ThemeController.to.getIsDarkMode
                          ? greyColor.withOpacity(.39)
                          : strokeColor,
                    ),
                    borderRadius: BorderRadius.circular(8),
                    color: ThemeController.to.getIsDarkMode
                        ? containerColorDarkTheme
                        : Colors.white,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButtonFormField<String>(
                      // value: 'gender',
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'required_field'.trParams({
                            'name': 'currency'.tr,
                          });
                        }
                        return null;
                      },
                      value: controller.getDepositCurrencySelect(),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      icon: const Icon(Icons.keyboard_arrow_down_outlined),
                      decoration: InputDecoration(
                        errorText:
                            controller.withdrawCurrencyError.value.isEmpty
                                ? null
                                : controller.withdrawCurrencyError.value,
                        constraints: BoxConstraints(minHeight: 48.h),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.transparent,
                          ),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                        ),
                        // errorBorder:
                        //     UnderlineInputBorder(borderSide: BorderSide(width: 0)),
                        // focusedErrorBorder:
                        //     UnderlineInputBorder(borderSide: BorderSide(width: 0)),
                      ),
                      hint: Text(
                        'currency'.tr,
                        style: TextStyle(
                          fontFamily:
                              Get.locale?.languageCode.compareTo('ar') == 0
                                  ? FontFamily.tajawal
                                  : FontFamily.inter,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w500,
                          color: ThemeController.to.getIsDarkMode
                              ? unselectedBottomBarItemColorDarkTheme
                              : textFieldColor,
                        ),
                      ),
                      style: TextStyle(
                        //fontFamily: FontFamily.inter,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: ThemeController.to.getIsDarkMode
                            ? unselectedBottomBarItemColorDarkTheme
                            : textColor,
                      ),
                      isDense: true,
                      isExpanded: true,
                      items: [
                        ...controller
                            .getCurrencies()
                            .map(
                              (Currency e) => DropdownMenuItem<String>(
                                child: Text(
                                  Get.locale?.languageCode.compareTo('ar') == 0
                                      ? e.currencyId!
                                      : e.currencySign!,
                                  style: TextStyle(
                                    fontFamily: Get.locale?.languageCode
                                                .compareTo('ar') ==
                                            0
                                        ? FontFamily.tajawal
                                        : FontFamily.inter,
                                  ),
                                ),
                                value:
                                    Get.locale?.languageCode.compareTo('ar') ==
                                            0
                                        ? e.currencyId!
                                        : e.currencySign!,
                              ),
                            )
                            .toList(),
                      ],
                      // onChanged: controller.setCurrencySelect,
                      onChanged: null,
                    ),
                  ),
                ),
                SizedBox(
                  height: 10.h,
                )
              ],
            ),
          ),
          SizedBox(height: 40.h),
          Container(
            margin: EdgeInsets.only(left: 16.w, right: 15.w),
            child: TextButton(
              onPressed: (){
                if(controller.getWithdrawelAbality()){
                  print("object");
WithrawNote(context, controller.withdrawAmountTextEditingController.value.text);
                }
                
               
              },
              style: TextButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                // primary: mainColor,
                backgroundColor: controller.getWithdrawelAbality()
                    ? (ThemeController.to.getIsDarkMode
                        ? orangeColor
                        : orangeColor)
                    : orangeColor.withOpacity(.4),
              ),
              child: Text(
                'submit_withdraw'.tr,
                style: TextStyle(
                  //fontFamily: FontFamily.inter,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 100.h,
          )
        ],
      ),
    );
  }
}
