import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/utils/extension.dart';

import '../../../components/easy_toast.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/color.dart';
import 'city_select_page_controller.dart';

class CitySelectPage extends GetView<CitySelectPageController> {
  const CitySelectPage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: Colors.white),
      title: Text(
        "选择城市",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white,
          fontSize: 18.w,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Stack(
        alignment: Alignment.centerRight,
        children: <Widget>[
          Obx(
            () {
              return ListView.builder(
                controller: controller.scrollController,
                itemCount: controller.cityList.length,
                itemBuilder: (context, index) {
                  bool visibility = false;
                  if (index >= 1) {
                    if (controller.cityList[index - 1].initial !=
                        controller.cityList[index].initial) {
                      visibility = true;
                    }
                  } else {
                    visibility = true;
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      visibility == true
                          ? Container(
                              height: 26.w,
                              alignment: Alignment.centerLeft,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.1),
                              ),
                              child: Text(
                                controller.cityList[index].initial!
                                    .toUpperCase(),
                                style: TextStyle(
                                  color: COLOR.themeSelectedColor,
                                  fontSize: 13.w,
                                ),
                              ).marginOnly(left: 15.w),
                            )
                          : const SizedBox.shrink(),
                      Container(
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: <Widget>[
                            Text(
                              controller.cityList[index].name ?? '',
                              style: TextStyle(
                                color: controller.cityList[index].name ==
                                        controller.currentCity
                                    ? COLOR.themeSelectedColor
                                    : COLOR.color_999999,
                                fontSize: 13.w,
                                fontWeight: controller.cityList[index].name ==
                                        controller.currentCity
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                              ),
                            ),
                            controller.cityList[index].name ==
                                    controller.currentCity
                                ? Image.asset(
                                    AppImagePath.community_city_selected,
                                    width: 13.w,
                                    height: 13.w,
                                  ).marginOnly(left: 5.w, bottom: 2.w)
                                : const SizedBox.shrink(),
                          ],
                        ).marginOnly(left: 15.w, top: 15.w, bottom: 15.w),
                      ).onOpaqueTap(() {
                        final selectedItem =
                            controller.cityList[index].name ?? '';
                        Get.back(result: selectedItem);
                      }),
                    ],
                  );
                },
              );
            },
          ),
          Obx(() {
            return SizedBox(
              width: 40,
              child: ListView.builder(
                itemCount: controller.letterIndex.length,
                itemBuilder: (context, index) {
                  return Center(
                    child: Text(
                      controller.letterIndex[index],
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 12.w,
                      ),
                    ).marginOnly(top: 5.w, bottom: 5.w).onOpaqueTap(() {
                      final targetLetter = controller.letterIndex[index];
                      final targetIndex = controller.cityList.indexWhere(
                          (city) =>
                              city.initial!.toUpperCase() == targetLetter);
                      if (targetIndex != -1) {
                        controller.scrollController.animateTo(
                          targetIndex * 50.0,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                      EasyToast.show(controller.letterIndex[index]);
                    }),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}
