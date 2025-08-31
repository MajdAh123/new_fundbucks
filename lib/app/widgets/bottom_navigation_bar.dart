import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:app/app/modules/home/controllers/contact_controller.dart';
import 'package:app/app/modules/home/controllers/home_controller.dart';
import 'package:app/app/modules/theme_controller.dart';
import 'package:app/app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class StretchedBottomNavigationBar extends GetView<HomeController> {
  StretchedBottomNavigationBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (con_) {
      return Obx(
        () => SizedBox(
          // height: 85.h,
          // color: Colors.red,
          child: AnimatedNotchBottomBar(
            durationInMilliSeconds: 3,
            circleMargin: 10,
            elevation: 10,
            notchColor:ThemeController.to.getIsDarkMode?Color.fromARGB(255, 4, 119, 67): Color(0xff23B371),
      // topMargin: 20,
            // pageController: controller.pageController,
            showLabel: true,
            bottomBarWidth: MediaQuery.of(context).size.width,
            removeMargins: true,
            bottomBarHeight: 65.h,
            showTopRadius: true,
            shadowElevation: 5,

            itemLabelStyle: TextStyle(
              fontSize: 12.sp,
              color: ThemeController.to.getIsDarkMode
                  ? Colors.white
                  : Colors.white,
            ),
            // notchColor: Colors.red,

            color: ThemeController.to.getIsDarkMode
                ? mainColorDarkTheme
                : mainColor,
               
            // pageController: _pageController,
            bottomBarItems: [
              BottomBarItem(
                inActiveItem: Image.asset(
                  'assets/images/png/bottombar/Person.png',
                  color: controller.passport_status.value == 0
                      ? Colors.amber
                      :ThemeController.to.getIsDarkMode?backgroundColorDarkTheme: Colors.white,
                ),
                activeItem: Image.asset(
                  color: controller.passport_status.value == 0
                      ? Colors.amber
                      : ThemeController.to.getIsDarkMode?backgroundColorDarkTheme: Colors.white,
                  'assets/images/png/bottombar/Person.png',
                ),
                // itemLabel: 'profile'.tr,
                itemLabelWidget: Text(
                  'profile'.tr,
                  style: TextStyle(
                    color: controller.passport_status.value == 0
                        ? Colors.amber
                        : ThemeController.to.getIsDarkMode
                            ? const Color.fromARGB(255, 18, 18, 18)
                            : Colors.white,
                    fontSize: 12.sp,
                  ),
                ),
              ),
              BottomBarItem(
                inActiveItem: Stack(
                  children: [
                    Image.asset(
                      'assets/images/png/bottombar/marketing.png',
                      color: Get.find<ContactController>()
                              .checkIfTheresANewMessage()
                          ? Colors.amber
                          : ThemeController.to.getIsDarkMode?backgroundColorDarkTheme: Colors.white,
                    ),
                  ],
                ),
                activeItem: Image.asset(
                  'assets/images/png/bottombar/marketing.png',
                  color:
                      ThemeController.to.getIsDarkMode?backgroundColorDarkTheme: Colors.white,
                ),
                itemLabelWidget: Text(
                  'marketing'.tr,
                  style: TextStyle(
                    color:
                        ThemeController.to.getIsDarkMode
                                ? const Color.fromARGB(255, 18, 18, 18)
                                : Colors.white,
                    fontSize: 11.sp,
                  ),
                  textAlign: TextAlign.center,
                ),
                // itemLabel: 'contact_us'.tr,
              ),

              ///svg item
              BottomBarItem(
                inActiveItem: Image.asset(
                  'assets/images/png/bottombar/Money Bag.png',
                  color: ThemeController.to.getIsDarkMode?backgroundColorDarkTheme: Colors.white,
                ),
                activeItem: Image.asset(
                  'assets/images/png/bottombar/Money Bag.png',
                  color:ThemeController.to.getIsDarkMode?backgroundColorDarkTheme: Colors.white,
                ),
                itemLabelWidget: Text(
                  'account'.tr,
                  style: TextStyle(
                    color: ThemeController.to.getIsDarkMode
                        ? const Color.fromARGB(255, 18, 18, 18)
                        : Colors.white,
                    fontSize: 12.sp,
                  ),
                ),
              ),
              BottomBarItem(
                inActiveItem: Image.asset(
                  'assets/images/png/bottombar/Exchange.png',
                  color: ThemeController.to.getIsDarkMode?backgroundColorDarkTheme: Colors.white,
                ),
                activeItem: Image.asset(
                  'assets/images/png/bottombar/Exchange.png',
                  color: ThemeController.to.getIsDarkMode?backgroundColorDarkTheme: Colors.white,
                ),
                // itemLabel: 'transfer'.tr,
                itemLabelWidget: Text(
                  'requests'.tr,
                  style: TextStyle(
                    color: ThemeController.to.getIsDarkMode
                        ? const Color.fromARGB(255, 18, 18, 18)
                        : Colors.white,
                    fontSize: 12.sp,
                  ),
                  maxLines: 2,
                ),
              ),

              BottomBarItem(
                inActiveItem: Image.asset(
                  'assets/images/png/bottombar/Purchase Order.png',
                 
                  color: ThemeController.to.getIsDarkMode?backgroundColorDarkTheme: Colors.white,
                ),
                activeItem: Image.asset(
                  
                  'assets/images/png/bottombar/Purchase Order.png',
                  color: ThemeController.to.getIsDarkMode?backgroundColorDarkTheme: Colors.white,
                ),
                // itemLabel: 'reports'.tr,
                itemLabelWidget: Text(
                  'reports'.tr,
                  style: TextStyle(
                    color: ThemeController.to.getIsDarkMode
                        ? const Color.fromARGB(255, 18, 18, 18)
                        : Colors.white,
                    fontSize: 12.sp,
                  
                    
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
            notchBottomBarController: NotchBottomBarController(
              index: controller.delayIndex.value,
            ),
            onTap: (int value) {
              controller.setIndex(value);
              con_.update();
              // controller.navigatePage(value);
            },
            kIconSize: 24,
            kBottomRadius: 0,
          ),
        ),
      );
    });

    //  Obx(
    //   () => SizedBox(
    //     height: 65.h,
    //     child: CustomPaint(
    //       painter: StretchedBottomNavigationBarPainter(
    //         color: ThemeController.to.getIsDarkMode
    //             ? containerColorDarkTheme
    //             : containerColorLightTheme,
    //       ),
    //       child: Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    //         crossAxisAlignment: CrossAxisAlignment.center,
    //         children: [
    //           StretchedBottomNavigationBarItem(
    //             title: 'account'.tr,
    //             isHome: false,
    //             icon: Carbon.inventory_management,
    //             index: 0,
    //           ),
    //           StretchedBottomNavigationBarItem(
    //             title: 'reports'.tr,
    //             isHome: false,
    //             icon: Carbon.chart_cluster_bar,
    //             index: 1,
    //           ),
    //           StretchedBottomNavigationBarItem(
    //             title: 'transfer'.tr,
    //             isHome: false,
    //             icon: Carbon.repeat,
    //             index: 2,
    //             isSelected: controller.getIndex() == 2,
    //           ),
    //           StretchedBottomNavigationBarItem(
    //             title: 'contact_us'.tr,
    //             isHome: false,
    //             icon: Carbon.email_new,
    //             index: 3,
    //             isNotification:
    //                 Get.find<ContactController>().checkIfTheresANewMessage(),
    //           ),
    //           // Stack(
    //           //   children: [
    //           StretchedBottomNavigationBarItem(
    //             title: 'profile'.tr,
    //             isHome: false,
    //             icon: La.user,
    //             index: 4,
    //             // iswarning: controller.passport_status.value == 0,
    //           ),
    //           // Icon(Icons.warning_amber_rounded)
    //           //   ],
    //           // ),
    //         ],
    //       ),
    //     ),
    //   ),
    // );
  }
}
