/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:55:58
 * @LastEditTime: 2025-06-18 09:20:03
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /soul_app/lib/views/player/video_play_page.dart
 */
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:media_kit_video/media_kit_video.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soul_app/routes/routes.dart';
import 'package:soul_app/utils/extension.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../../assets/styles.dart';
import '../../components/easy_button.dart';
import '../../components/image_view.dart';
import '../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../components/text_view.dart';
import '../../generate/app_image_path.dart';
import '../../utils/ad_jump.dart';
import '../../utils/color.dart';
import '../../utils/enum.dart';
import '../../utils/logger.dart';
import 'controllers/video_play_controller.dart';
import 'views/av_player_info.dart';
import 'views/av_player_loading.dart';
import 'views/choose_line_view.dart';
import 'views/comment_list.dart';
import 'views/media_kit_custom_controls.dart' as custom;
import 'views/stop_ad.dart';

class VideoPlayPage extends StatelessWidget {
  const VideoPlayPage({super.key});

  double _aspRatio(VideoPlayController _) {
    var w = _.currentVideo.width ?? 16.0;
    if (w == 0) w = 16.0;
    var h = _.currentVideo.height ?? 9.0;
    if (h == 0) w = 9.0;
    final asp = w / h;
    return asp;
  }

  _buildPlayer(VideoPlayController _, BuildContext context) {
    final unInitialized = !_.playerInitialized || _.player == null;
    if (unInitialized) return const AvPlayerLoading();
    final videoH = VideoPlayController.videoH;
    const themColor = COLOR.playerThemColor;
    final key = Key('${_.currentVideo.videoId ?? 0}');
    final themeData = MaterialVideoControlsThemeData(
      seekBarPositionColor: themColor,
      seekBarThumbColor: themColor,
      seekBarAlignment: Alignment.center,
      bufferingIndicatorBuilder: (_) => const AvPlayerLoading(),
    );
    final controls = MaterialVideoControlsTheme(
      normal: themeData,
      fullscreen: themeData,
      child: custom.MediaKitCustomControls(
        buildContext: context,
        viewSize: Size(Get.width, videoH),
        asp: _aspRatio(_),
        texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
      ),
    );

    final h = MediaQuery.of(context).size.height;
    return Video(
      width: double.infinity,
      height: isFullscreen(context) ? h : VideoPlayController.videoH,
      key: key,
      aspectRatio: _aspRatio(_),
      controller: _.playerVC!,
      controls: (videoState) => controls,
      onEnterFullscreen: () async {
        _fullScPlay();
      },
      onExitFullscreen: () async {
        _fullScPlay();
      },
    );
  }

  void btnFunction(bool isVip, [VideoPlayController? _]) {
    if (isVip) {
      if (_ != null) {
        Get.toVip();
      } else {
        Get.toShare();
      }
    } else {
      if (_ != null) {
        _.purVideo();
      } else {
        Get.toVip();
      }
    }
  }

  _buildBtns(VideoPlayController _) {
    var isVipVideo = _.currentVideo.reasonType == VideoReasonTypeValueEnum.VIP;
    final bgColor = COLOR.hexColor('#ff9000');
    const txtColor = COLOR.black;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 7.w),
          decoration: BoxDecoration(
              color: bgColor, borderRadius: BorderRadius.circular(18.w)),
          child: Text(
            isVipVideo ? '邀请好友' : '上传视频',
            style: TextStyle(color: txtColor, fontSize: 16.w),
          ),
        ).onTap(() {
          btnFunction(isVipVideo);
        }),
        20.w.horizontalSpace,
        Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 7.w),
          decoration: BoxDecoration(
              color: bgColor, borderRadius: BorderRadius.circular(18.w)),
          child: Text(
            isVipVideo ? '开通会员' : '${_.currentVideo.price}金币购买',
            style: TextStyle(color: txtColor, fontSize: 16.w),
          ),
        ).onTap(() {
          btnFunction(isVipVideo, _);
        })
      ],
    );
  }

  _buildPermission(VideoPlayController _) {
    if (_.showTip) {
      final isPay =
          _.currentVideo.reasonType == VideoReasonTypeValueEnum.NeedPay;
      final title = isPay ? '此视频为金币视频' : '试看结束';
      final tip = isPay ? '购买即可观看完整版' : '分享或开通会员观看完整版';
      return Positioned.fill(
          child: Stack(
        children: [
          Container(
            color: const Color.fromRGBO(0, 0, 0, 0.6),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title,
                    style: TextStyle(fontSize: 16.w, color: Colors.white)),
                Text(tip,
                    style: TextStyle(
                        fontSize: 18.w,
                        color: Colors.white,
                        fontWeight: FontWeight.w600)),
                20.w.verticalSpace,
                _buildBtns(_)
              ],
            ),
          ),
          Positioned(
              top: 24,
              left: 12,
              child: const Icon(
                Icons.arrow_back_ios,
                size: 25,
                color: COLOR.white,
              ).onTap(Get.back))
        ],
      ));
    }
    return const SizedBox.shrink();
  }

  Widget _buildPlayAdMark(VideoPlayController _) {
    final hasAd = _.playerInitialized &&
        _.markAd != null &&
        _.markAd!.adImage != null &&
        _.markAd!.adImage!.isNotEmpty &&
        _.showMarkAd &&
        _.markAdTimerCount > 0;
    final size = Size(30.w, 30.w);
    final adSize = Size(160.w, 32.w);
    return Visibility(
      visible: hasAd,
      child: Positioned(
        left: 12.w,
        bottom: kIsWeb ? 10.w : 35.w,
        width: adSize.width + size.height / 2,
        height: adSize.height + size.height / 2,
        child: (_.markAd != null &&
                _.markAd!.adImage != null &&
                _.markAd!.adImage!.isNotEmpty)
            ? Stack(
                children: [
                  Positioned(
                    bottom: 0,
                    left: 0,
                    child: ImageView(
                      src: _.markAd!.adImage ?? '',
                      fit: BoxFit.fill,
                      width: adSize.width,
                      height: adSize.height,
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: size.width,
                      height: size.height,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: const Color.fromRGBO(0, 0, 0, 0.6),
                          borderRadius:
                              BorderRadius.circular(size.height / 2.0)),
                      child: Text(
                        '${_.markAdTimerCount}',
                        style: kTextStyle(Colors.white, fontsize: 12.w),
                      ),
                    ),
                  ),
                ],
              ).onTap(() {
                if (_.markAd != null) {
                  kAdjump(_.markAd!);
                }
              })
            : const SizedBox.shrink(),
      ),
    );
  }

  ///跳转
  void jumpForceAd(VideoPlayController _) {
    jumpExternalAddress(_.fullAd?.adJump ?? '', {
      "adId": _.fullAd?.adId ?? 0,
      "forceAd": _.currentVideo.forceAd ?? false,
    });
  }

  void _dismissForceAd(VideoPlayController _) {
    _.showFullAd = false;
    _.update();
  }

  Widget _buildFullAd(VideoPlayController _) {
    final hasAd = _.playerInitialized && _.fullAd != null && _.showFullAd;
    if (!hasAd) return const SizedBox.shrink();
    final buttonTxt = _.fullAdTimerCount > 0 ? '${_.fullAdTimerCount}s' : '跳过';
    return SizedBox(
      height: VideoPlayController.videoH,
      width: double.infinity,
      child: Stack(
        children: [
          ImageView(
            src: _.fullAd?.adImage ?? '',
            width: double.infinity,
            height: VideoPlayController.videoH,
            fit: BoxFit.fill,
          ).onTap(() => jumpForceAd(_)),
          Positioned(
            right: 12.w,
            bottom: 12.w,
            child: EasyButton(
              buttonTxt,
              textStyle: kTextStyle(Colors.white, fontsize: 14.w),
              width: 80.w,
              height: 30.w,
              backgroundColor: Colors.black.withOpacity(0.8),
              borderRadius: BorderRadius.circular(15.w),
              onTap: () {
                final count = _.fullAdTimerCount;
                if (count > 0) {
                  jumpForceAd(_);
                  return;
                }
                final force = _.currentVideo.forceAd ?? false;
                if (force) {
                  jumpForceAd(_);
                  _dismissForceAd(_);
                  return;
                }
                _dismissForceAd(_);
              },
            ),
          )
        ],
      ),
    );
  }

  void _visibleAction(VisibilityInfo info) {
    if (info.visibleFraction == 1) {
    } else if (info.visibleFraction == 0.0) {
      /// push了或者销毁了
      final isLive = Get.isRegistered<VideoPlayController>() ||
          Get.isPrepared<VideoPlayController>();
      if (isLive) {
        ///暂停
        final _ = Get.find<VideoPlayController>();
        _.player?.pause();
      }
    }
  }

  ///顶部播放器
  _buildPlayerView(VideoPlayController _, BuildContext context) {
    return SizedBox(
      height: VideoPlayController.videoH,
      child: Stack(
        children: [
          _buildPlayer(_, context),
          _buildPermission(_),
          _buildPlayAdMark(_),
          StopAd(vc: _),
          _buildFullAd(_),
        ],
      ),
    );
  }

  Widget _buildItem(
      {required String title, required String icon, VoidCallback? onTap}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(icon, width: 16.w, height: 16.w),
        5.horizontalSpace,
        TextView(text: title, color: Colors.white, fontSize: 12.w)
      ],
    ).onTap(onTap);
  }

  _buildTabHeaders(
    List<String> titles, {
    required VideoPlayController controller,
  }) {
    final tabsss = titles.map((e) {
      if (e == '视频') return Tab(text: e);
      final num = controller.currentVideo.commentNum ?? 0;
      final hasComment = num > 0;

      ///评论单独处理
      return Row(
        children: [
          Tab(text: e),
          SizedBox(width: 3.w),
          if (hasComment) TextView(text: '$num')
        ],
      );
    }).toList();

    final line = controller.currentVideo.cdnRes?.line ?? '';
    final currentLine = line.isEmpty ? '更换线路' : line;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TabBar(
          tabs: tabsss,
          controller: controller.tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          indicatorSize: TabBarIndicatorSize.label,
          indicator: EasyFixedIndicator(
              borderRadius: Styles.borderRadius.m,
              color: Colors.white,
              width: 20.w,
              height: 3.w),
          labelStyle: TextStyle(
              color: COLOR.white, fontSize: 16.w, fontWeight: FontWeight.bold),
          unselectedLabelStyle:
              TextStyle(color: const Color(0xffa4a4b2), fontSize: 16.w),
          indicatorPadding: EdgeInsets.only(bottom: 5.w),
          dividerColor: Colors.transparent,
        ),
        Expanded(
            child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            15.horizontalSpace,
            _buildItem(
              title: currentLine,
              icon: AppImagePath.player_line,
              onTap: () => Get.bottomSheet(
                isDismissible: true,
                isScrollControlled: true,
                backgroundColor: const Color(0xff212121),
                ChooseLineView(
                  controller: controller,
                  onTap: (line) {
                    controller.changeLine(line);
                    Get.back();
                  },
                ),
              ),
            ),
          ],
        )),
      ],
    ).basePaddingHorizontal;
  }

  Widget _buildBottom(VideoPlayController controller) {
    final titles = ["视频", "评论"];
    return Expanded(
      child: DefaultTabController(
        length: titles.length,
        child: Column(
          children: [
            _buildTabHeaders(titles, controller: controller),
            Expanded(
              child: TabBarView(
                controller: controller.tabController,
                children: [
                  AvPlayerInfo(vc: controller),
                  PlayCommentList(
                      type: CommentTypeEnumValue.player,
                      videoId: controller.currentVideo.videoId ?? 0),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<VideoPlayController>();
    return VisibilityDetector(
      key: const Key('video-player'),
      onVisibilityChanged: _visibleAction,
      child: SafeArea(
        bottom: false,
        child: Scaffold(
          backgroundColor: Colors.black,
          body: GetBuilder<VideoPlayController>(
            init: _,
            dispose: (state) {
              logger.d('VideoPlayController dispose called');
              final player = state.controller?.player;
              player?.pause();
            },
            builder: (__) {
              if (_.player == null) return const AvPlayerLoading();
              return Center(
                child: Column(
                  children: [
                    _buildPlayerView(_, context),
                    _buildBottom(_),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  ///全屏后或退出后自动播放
  void _fullScPlay() {
    Timer.periodic(
      const Duration(milliseconds: 1000),
      (timer) {
        timer.cancel();
        final isLive = Get.isPrepared<VideoPlayController>() ||
            Get.isRegistered<VideoPlayController>();
        if (isLive) {
          final controller = Get.find<VideoPlayController>();
          controller.player?.play();
        }
      },
    );
  }
}
