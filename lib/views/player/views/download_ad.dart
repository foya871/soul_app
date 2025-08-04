/*
 * @Author: wangdazhuang
 * @Date: 2025-02-20 19:13:43
 * @LastEditTime: 2025-06-18 09:14:45
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /soul_app/lib/views/player/views/download_ad.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soul_app/components/ad/ad.dart';
import 'package:soul_app/utils/extension.dart';

import '../../../assets/styles.dart';
import '../../../components/circle_image.dart';
import '../../../components/easy_button.dart';
import '../../../utils/ad_jump.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';

class DownloadAd extends StatefulWidget {
  const DownloadAd({super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<DownloadAd> {
  AdInfoModel? ad;

  @override
  void initState() {
    // final list = adHelper.getAdLoadInOrder(AdApiType.PLAY_DOWNLOAD);
    // if (list.isNotEmpty) {
    //   ad = list.first;
    //   if (mounted) {
    //     setState(() {});
    //   }
    // }
    super.initState();
  }

  void tapAd() {
    if (ad == null) return;
    kAdjump(ad!);
  }

  _buildDownloadBtn() {
    return EasyButton.child(
      Text(
        '下载体验',
        style: kTextStyle(Colors.black, fontsize: 13.w),
      ),
      backgroundColor: COLOR.hexColor("#ff9000"),
      borderRadius: BorderRadius.circular(16.w),
      width: 72.w,
      height: 32.w,
    );
  }

  _buildCenterContent() {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ad?.adName ?? '',
            style: kTextStyle(Colors.white,
                fontsize: 14.w, weight: FontWeight.w500),
          ),
          5.verticalSpace,
          Text(
            ad?.adDescription ?? '',
            style: kTextStyle(Colors.white.withOpacity(0.6), fontsize: 12.w),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (ad == null) return const SizedBox.shrink();
    return SizedBox(
      height: 50.w,
      child: Row(
        children: [
          CircleImage.network(ad!.adImage ?? '', size: 44.w),
          5.w.horizontalSpace,
          _buildCenterContent(),
          _buildDownloadBtn(),
        ],
      ),
    ).onTap(tapAd);
  }
}
