/*
 * @Author: wangdazhuang
 * @Date: 2025-02-20 19:13:43
 * @LastEditTime: 2025-06-18 09:14:19
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /soul_app/lib/views/player/views/common_ad.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soul_app/components/ad/ad.dart';
import 'package:soul_app/utils/extension.dart';

import '../../../components/image_view.dart';
import '../../../utils/ad_jump.dart';
import '../../../utils/enum.dart';

class CommonAd extends StatefulWidget {
  const CommonAd({super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<CommonAd> {
  AdInfoModel? ad;

  @override
  void initState() {
    ad = adHelper.getAdInfo(AdApiType.INSERT_IMAGE);
    if (mounted && ad != null) {
      setState(() {});
    }
    super.initState();
  }

  void tapAd() {
    if (ad == null) return;
    kAdjump(ad!);
  }

  @override
  Widget build(BuildContext context) {
    if (ad == null) return const SizedBox.shrink();
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.w)),
      clipBehavior: Clip.hardEdge,
      child: AspectRatio(
        aspectRatio: 710 / 200,
        child: ImageView(
        src: ad!.adImage ?? '',
      )),
    ).onTap(tapAd);
  }
}
