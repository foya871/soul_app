import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/modules/comics_list_by_station/module.dart';

import 'controller.dart';

class ComicsListByStationPage
    extends GetView<ComicsListByStationPageController> {
  const ComicsListByStationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: DefaultTabController(
        length: controller.orderTypes.length,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: Text(controller.stationName),
            bottom: TabBar(
              // isScrollable: true,
              // tabAlignment: TabAlignment.start,
              dividerHeight: 0,
              dividerColor: Colors.transparent,
              indicator: BoxDecoration(
                  color: const Color(0xffff9000).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(23)),
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorPadding:
                  EdgeInsets.only(left: 5.w, right: 5.w, bottom: 7.w, top: 5.w),
              labelStyle: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xffff9000)),
              unselectedLabelStyle: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white.withValues(alpha: 0.6),
              ),
              tabs: controller.orderTypes.map((e) => Tab(text: e.$1)).toList(),
            ),
          ),
          body: TabBarView(
            children: controller.orderTypes
                .map((e) => ComicsListByStationModule(
                      stationId: controller.stationId,
                      orderType: e.$2,
                    ))
                .toList(),
          ),
        ),
      ),
    );
  }
}
