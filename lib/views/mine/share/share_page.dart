/*
 * @Author: wangdazhuang
 * @Date: 2025-02-19 13:36:35
 * @LastEditTime: 2025-03-14 09:29:20
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /soul_app/lib/views/mine/share/share_page.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/assets/styles.dart';
import 'package:soul_app/components/app_bar/app_bar_view.dart';
import 'package:soul_app/components/text_view.dart';
import 'package:soul_app/routes/routes.dart';
import 'package:soul_app/utils/color.dart';
import 'package:soul_app/utils/extension.dart';
import 'package:soul_app/views/mine/share/agent/agent_page.dart';
import 'share_page_controller.dart';

class SharePage extends GetView<SharePageController> {
  const SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161616,
      appBar: _buildAppBar(),
      // body: _buildBodyView(),
      body: const AgentPage(),
    );
  }

  _buildAppBar() {
    return AppBarView(
      titleText: "分享推广",
      actions: [
        TextView(
          text: "我的推广",
          style: kTextStyle(COLOR.white, fontsize: 14.w),
        ).marginRight(14.w).onOpaqueTap(() {
          Get.toNamed(Routes.minepromotion);
        })
      ],
    );
  }
}
