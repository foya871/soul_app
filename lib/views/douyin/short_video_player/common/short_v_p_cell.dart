import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video.dart';

import '../../../../assets/styles.dart';
import '../../../../components/base_page/base_error_widget.dart';
import '../../../../components/generic_player/generic_player.dart';
import '../../../../components/generic_player/generic_player_model.dart';
import '../../../../components/generic_player/generic_player_option.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../services/app_service.dart';
import '../../../../utils/color.dart';
import '../../../../utils/consts.dart';
import '../../../../utils/extension.dart';
import '../../../player/views/av_player_loading.dart';
import 'ad/short_v_p_pause_ad.dart';
import 'short_v_p_cell_controller.dart';
import 'short_v_p_desc_area.dart';
import 'short_v_p_operation_area.dart';
import 'short_v_p_top_area.dart';
import 'short_video_model.dart';

class ShortVPCell extends StatelessWidget {
  final ShortVideoModel video;
  final ShortVPCellController controller;
  final double topHeight;
  final Alignment? seekBarAlignment;
  final double? uiLayerBottomMargin;
  final EdgeInsets? bottomButtonBarMargin;

  const ShortVPCell(
    this.video, {
    super.key,
    required this.controller,
    required this.topHeight,
    this.seekBarAlignment,
    this.uiLayerBottomMargin,
    this.bottomButtonBarMargin,
  });

  Widget _buildPlayer(BuildContext context) => GenericPlayer(
        key: ValueKey(video.detail?.videoUrl ?? ''),
        GenericPlayerModel(
          coverImg: video.detail?.vCover ?? '',
          playUrl: video.detail!.playerPath,
        ),
        option: GenericPlayerOption(
          enableLocalServer: true,
          controller: controller.playerController,
          onCompleted: controller.onPlayCompleted,
          onVolume: controller.onVolume,
          initVolume: controller.pageController.volume,
          // initSpeed: controller.pageController.initSpeed,
          controlsThemeFullscreen:
              kDefaultMaterialVideoControlsThemeDataFullscreen.copyWith(
            seekBarThumbColor: COLOR.playerThemColor,
            seekBarPositionColor: COLOR.playerThemColor,
            bufferingIndicatorBuilder: (_) => const AvPlayerLoading(),
            topButtonBar: [
              IconButton(
                onPressed: () => controller.playerController.toggleFullscreen(),
                icon: const Icon(
                  Consts.defaultBackButtonIcon,
                  color: COLOR.white,
                ),
              ),
              5.horizontalSpace,
              Expanded(child: Text(video.detail!.title!)),
            ],
          ),
          controlsThemeNormal: GeneriVideoControlsNormalThemeData(
              pause: ShortVPPauseAd(play: controller.playerController.play),
              bufferingIndicatorBuilder: (_) => const AvPlayerLoading(),
              displaySeekBar: true,
              visibleOnMount: true,
              bottomButtonBarMargin: bottomButtonBarMargin ??
                  const EdgeInsets.only(left: 16.0, right: 8.0),
              seekBarAlignment: Alignment.center,
              bottomButtonBar: [
                5.horizontalSpace,
                MaterialPositionIndicator(
                    style: kTextStyle(Colors.white, fontsize: 13.w)),
                5.horizontalSpace,
                const Expanded(child: MaterialSeekBar()),
                5.horizontalSpace,
              ]),
        ),
      );

  Widget _buildFullscreen() => LayoutBuilder(builder: (context, constraints) {
        final videoDetailWidth = video.detail!.width ?? 0;
        final videoDetailHeight = video.detail!.height ?? 0;
        if (videoDetailWidth == 0 || videoDetailHeight == 0) {
          return const SizedBox.shrink();
        }
        final asp = videoDetailWidth / videoDetailHeight;
        if (asp < (16 / 9)) return const SizedBox.shrink();
        final maxWidth = constraints.maxWidth;
        final maxHeight = constraints.maxHeight;
        if (maxWidth.isInfinite || maxHeight.isInfinite) {
          assert(false, 'short_v_p_cell bad fullscreen constraints');
          return const SizedBox.shrink();
        }
        final videoRealHeight = maxWidth / asp;
        final paddingTop = maxHeight / 2 + videoRealHeight / 2 + 7.w;

        return SizedBox.expand(
          child: Column(
            children: [
              SizedBox(height: paddingTop),
              Image.asset(
                AppImagePath.short_short_full,
                width: 97.w,
                height: 33.w,
              ).onTap(controller.playerController.toggleFullscreen),
            ],
          ),
        );
      });

  Widget _buildOperations() => ShortVPOperationArea(
        controller.video.detail!,
        webMuted: false,
        onTapUnmute: () {},
        onTapChangeLine: controller.onTapSelectLine,
        current: controller.video.detail?.cdnRes,
      ).baseMarginR;

  Widget _buildUILayer() => Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // const ShortVPTopAd()
          //     .marginOnly(top: topHeight + 10.w, left: 14.w)
          //     .centerLeft,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (!controller.clearMode.value)
                Expanded(
                    child: ShortVPDescArea(
                  controller.video.detail!,
                  // onTapBuy: controller.onTapGoldBuy,
                )),
              30.horizontalSpace,
              _buildOperations(),
            ],
          ).marginOnly(left: 14.w, right: 2.w),
        ],
      );

  // Widget _buildUILayer() => Obx(
  //       () => ShortVPDescArea(
  //         controller.video.detail!,
  //         onTapBuy: controller.onTapGoldBuy,
  //         onTapClearMode: controller.toggleClearMode,
  //       ).baseMarginHorizontal,
  //     );

  Widget _buildTopAdLayer() {
    return Obx(() {
      if (Get.find<AppService>().shortShowAd) {
        return const ShortVPTopArea();
      }
      return const SizedBox.shrink();
    });
  }

  Widget _buildBody(BuildContext context) {
    return Column(children: [
      Expanded(
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 播放器
            Positioned.fill(
              child: Center(child: _buildPlayer(context))
                  .onTap(controller.playerController.playOrPause),
            ),

            // 全屏按钮
            Positioned.fill(child: Center(child: _buildFullscreen())),

            // 顶部广告放下吗， 关闭按钮再LogicLayer
            Positioned.fill(
              top: ScreenUtil().statusBarHeight + topHeight,
              child: _buildTopAdLayer(),
            ),

            Align(
              alignment: Alignment.bottomCenter,
              child: _buildUILayer().marginBottom(uiLayerBottomMargin),
            ),
          ],
        ),
      ),
      Container(
        color: COLOR.white,
        child: const SafeArea(
          top: false,
          child: SizedBox.shrink(),
        ),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return controller.obx(
      (_) => _buildBody(context),
      onLoading: const AvPlayerLoading(),
      onError: (_) => BaseErrorWidget(
        onTap: () {
          controller.waitLoadingDetail(forceRetry: true);
        },
      ),
    );
  }
}
