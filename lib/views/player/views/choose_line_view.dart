/*
 * @Author: wdz
 * @Date: 2025-06-13 09:42:53
 * @LastEditTime: 2025-06-18 09:10:26
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /soul_app/lib/views/player/views/choose_line_view.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/utils/extension.dart';

import '../../../assets/styles.dart';
import '../../../components/easy_button.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/text_view.dart';
import '../../../http/api/api.dart';
import '../../../model/play/cdn_model.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../controllers/video_play_controller.dart';
import 'av_player_loading.dart';

class ChooseLineView extends StatelessWidget {
  final VideoPlayController controller;
  final ValueCallback<CdnRsp>? onTap;
  const ChooseLineView({
    super.key,
    required this.controller,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: Api.fetchCdnLines(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Container(
              width: Get.width,
              height: 300.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.w),
                  topRight: Radius.circular(10.w),
                ),
              ),
              child: const AvPlayerLoading(),
            );
          }
          if (snapshot.hasError || snapshot.data?.isEmpty == true) {
            return Container(
              width: Get.width,
              height: 300.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.w),
                  topRight: Radius.circular(10.w),
                ),
              ),
              child: const NoData(),
            );
          }
          final items = snapshot.data!;
          return Container(
            width: Get.width,
            height: 300.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.w),
                topRight: Radius.circular(10.w),
              ),
            ),
            child: Column(
              children: [
                10.verticalSpace,
                TextView(
                    text: "选择线路",
                    fontSize: 15.w,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
                15.verticalSpace,
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.w,
                  children: items.map(
                    (e) {
                      final isme = controller.currentLindId == e.id;
                      final bgColor = isme
                          ? COLOR.playerThemColor
                          : Colors.white.withValues(alpha: 0.1);
                      final txtColor = isme ? Colors.black : Colors.white;
                      return EasyButton(
                        e.line ?? '',
                        borderWidth: 1.w,
                        borderRadius: BorderRadius.circular(4.w),
                        width: (Get.width - 44.w) / 3.0,
                        height: 40.w,
                        backgroundColor: bgColor,
                        textStyle: kTextStyle(txtColor, fontsize: 13.w),
                        onTap: () => onTap?.call(e),
                      );
                    },
                  ).toList(),
                ).baseMarginHorizontal,
              ],
            ),
          );
        });
  }
}
