/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 10:02:57
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-10 10:00:32
 * @FilePath: /soul_app/lib/components/announcement/announcement.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:soul_app/components/ad/ad.dart';
import 'package:soul_app/components/announcement/vertical_group_ads.dart';
import 'package:soul_app/components/image_view.dart';
import 'package:soul_app/generate/app_image_path.dart';
import 'package:soul_app/http/service/api_service.dart';
import 'package:soul_app/model/activity/activity_model.dart';
import 'package:soul_app/model/advertisements/app_update.dart';
import 'package:soul_app/model/announcement/announcement.dart';
import 'package:soul_app/utils/ad_jump.dart';
import 'package:soul_app/utils/extension.dart';

import '../../http/api/api.dart';
import '../../utils/logger.dart';
import 'notice_box.dart';
import 'open_screen_ads.dart';
import 'version_update_box.dart';

Future<AppUpdateModel?> checkVersion() async {
  if (!kIsWeb) {
    try {
      final updates = await httpInstance.get<AppUpdateModel>(
          url: 'sys/version/update', complete: AppUpdateModel.fromJson);
      if (updates is AppUpdateModel && updates.hasNewVersion == true) {
        return updates;
      }
      return null;
    } catch (e) {
      return null;
    }
  }
  return null;
}

///作为安卓更新用的
Future<String?> fetchLandMarkURL() async {
  try {
    final result = await Api.getShareLink();
    final url = result?.url ?? '';
    return url;
  } catch (e) {
    logger.d('$e');
    return null;
  }
}

bool isForceUpdate(AppUpdateModel? model) =>
    model != null && model.hasNewVersion == true && model.isForceUpdate == true;

void showAllEntranceAds(
    {bool? justBullet = false, VoidCallback? dismissAction}) async {
  ValueNotifier<int> acitveIdx = ValueNotifier(0);
  List<Widget> toastList = [];

  ///下一个或者直接消失
  // ignore: no_leading_underscores_for_local_identifiers
  void _dismissOrNextAction() {
    if (acitveIdx.value == toastList.length - 1) {
      SmartDialog.dismiss();
      if (justBullet == true) {
        dismissAction?.call();
      }
    } else {
      acitveIdx.value += 1;
    }
  }

  // ignore: no_leading_underscores_for_local_identifiers
  Widget _buildActivityAd(ActivityModel activity) {
    return Container(
      width: 300.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ValueListenableBuilder(
              valueListenable: acitveIdx,
              builder: (context, value, index) {
                return ImageView(
                  src: activity.coverPicture ?? '',
                  width: 300.w,
                  fit: BoxFit.fitWidth,
                  defaultPlace: AppImagePath.icon_placeholder_v,
                ).onTap(() => jumpExternalURL(activity.actUrl ?? "",
                    adId: activity.actId.toString()));
              }),
          10.verticalSpaceFromWidth,
          Icon(size: 40.w, Icons.cancel, color: Colors.white)
              .onTap(_dismissOrNextAction),
        ],
      ),
    );
  }

  AppUpdateModel? versionModel;

  String? androidApkURL;
  if (!kIsWeb && justBullet == false) {
    androidApkURL = await fetchLandMarkURL();
  }

  ///系统更新
  if (!kIsWeb && justBullet == false) {
    versionModel = await checkVersion();
    // versionModel = AppUpdateModel.test();
    logger.d('update:${versionModel != null}');
    if (versionModel != null && versionModel.hasNewVersion == true) {
      toastList.add(
        VersionUpdateBox(
          model: versionModel,
          androidApkURL: androidApkURL,
          dismiss: _dismissOrNextAction,
        ),
      );
    }
  }

  ///公告
  if (justBullet == false) {
    // final model = AnnouncementModel.test();
    final model = await httpInstance.get<AnnouncementModel>(
        url: 'sys/ann', complete: AnnouncementModel.fromJson);
    if (model != null) {
      toastList.add(NoticeBox(
        model: model,
        dismiss: _dismissOrNextAction,
      ));
    }
  }

  ///开屏广告
  if (justBullet == false) {
    final models = AdUtils().getAdLoadInOrder(AdApiType.INDEX_POP_ICON);
    if (models.isNotEmpty == true) {
      toastList.add(
        OpenScreenAds(
          models: models,
          dismiss: _dismissOrNextAction,
        ),
      );
    }
  }

  /// 弹窗广告
  final bulletAds = adHelper.getAdLoadInOrder(AdApiType.START_POP_UP);
  if (bulletAds.isNotEmpty) {
    final items = bulletAds.slices(3);
    if (items.isNotEmpty) {
      for (List<AdInfoModel> arr in items) {
        toastList.add(VerticalGroupAds(
          models: arr,
          dismiss: _dismissOrNextAction,
        ));
      }
    }
  } else {
    dismissAction?.call();
  }

  //活动 +弹窗广告
  // final activityRspModel = await httpInstance.get<HomeActivityModel>(
  //     url: 'activity/indexActs', complete: HomeActivityModel.fromJson);
  // if (activityRspModel != null && activityRspModel is HomeActivityModel) {
  //   final List<ActivityModel> actList = activityRspModel.actList ?? [];
  //   final activity = activityRspModel.act;
  //   if (activity != null) {
  //     toastList.add(_buildActivityAd(activity));
  //   }
  //   if (actList.isNotEmpty) {
  //     toastList.addAll(actList.map((v) => _buildActivityAd(v)).toList());
  //   }
  // }

  showAllAds({
    bool clickMaskDismiss = false,
    double width = double.infinity,
    double height = double.infinity,
  }) async {
    final filter = ImageFilter.blur(sigmaX: 10, sigmaY: 10.0);
    SmartDialog.show(
        maskColor: const Color.fromRGBO(0, 0, 0, 0.5),
        builder: (_) {
          return BackdropFilter(
              filter: filter,
              child: ValueListenableBuilder(
                  valueListenable: acitveIdx,
                  builder: (context, value, child) {
                    return toastList[value];
                  }));
        },
        clickMaskDismiss: clickMaskDismiss,
        onMask: () {
          if (isForceUpdate(versionModel)) return;
          _dismissOrNextAction();
        });
  }

  if (toastList.isEmpty) return;
  await showAllAds();
}
