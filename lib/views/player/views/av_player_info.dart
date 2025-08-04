/*
 * @Author: wdz
 * @Date: 2025-06-13 09:27:29
 * @LastEditTime: 2025-06-18 09:10:07
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /soul_app/lib/views/player/views/av_player_info.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/ad/ad.dart';
import 'package:soul_app/routes/routes.dart';
import 'package:soul_app/utils/extension.dart';

import '../../../assets/styles.dart';
import '../../../components/easy_button.dart';
import '../../../components/grid_view/heighted_grid_view.dart';
import '../../../components/image_view.dart';
import '../../../components/safe_state.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/tag/tags_model.dart';
import '../../../model/video_base_model.dart';
import '../../../utils/ad_jump.dart';
import '../../../utils/enum.dart';
import '../../../utils/utils.dart';
import '../controllers/video_play_controller.dart';
import 'common_ad.dart';
import 'download_ad.dart';

class AvPlayerInfo extends StatefulWidget {
  final VideoPlayController vc;

  const AvPlayerInfo({super.key, required this.vc});

  @override
  AvPlayerInfoState createState() => AvPlayerInfoState();
}

class AvPlayerInfoState extends SafeState<AvPlayerInfo> {
  VideoPlayController get _ => widget.vc;

  List<TagsModel> get tags => _.currentVideo.tags ?? [];

  bool get hasTags => tags.isNotEmpty;
  List<AdInfoModel> ads = List<AdInfoModel>.of([]);

  bool get _hasAds => ads.isNotEmpty;

  @override
  void initState() {
    ads = adHelper.getAdLoadInOrder(AdApiType.INSERT_ICON);
    super.initState();
  }

  ///点赞按钮
  _buildLikeBtn() {
    return Expanded(
        child: EasyButton.child(
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            _.currentVideo.like == true
                ? AppImagePath.player_like_y
                : AppImagePath.player_like,
            width: 18.w,
            height: 18.w,
          ),
          5.w.horizontalSpace,
          Text(
            Utils.numFmtCh(_.currentVideo.fakeLikes ?? 0),
            style: kTextStyle(Colors.white.withOpacity(0.8), fontsize: 12.w),
          )
        ],
      ),
      backgroundColor: const Color.fromRGBO(255, 255, 255, 0.2),
      height: 44.w,
      borderRadius: BorderRadius.circular(22.w),
      borderColor: const Color.fromRGBO(255, 255, 255, 0.23),
      borderWidth: 1.w,
      onTap: () {
        _.likeAction();
      },
    ));
  }

  //分享按钮
  _buildShareBtn() {
    return Expanded(
        child: EasyButton.child(
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(AppImagePath.player_share, width: 18.w, height: 18.w),
          5.w.horizontalSpace,
          Text(
            '分享',
            style: kTextStyle(Colors.white.withOpacity(0.8), fontsize: 12.w),
          )
        ],
      ),
      backgroundColor: const Color.fromRGBO(255, 255, 255, 0.2),
      height: 44.w,
      borderRadius: BorderRadius.circular(22.w),
      borderColor: const Color.fromRGBO(255, 255, 255, 0.23),
      borderWidth: 1.w,
      onTap: () {
        Get.toShare();
      },
    ));
  }

  ///2个按钮
  Widget _buildBottomBtns() {
    return SizedBox(
      width: double.infinity,
      height: 44.w,
      child: Stack(
        children: [
          Positioned.fill(
            child: Row(
              children: [
                _buildLikeBtn(),
                15.w.horizontalSpace,
                _buildShareBtn(),
              ],
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            child: Image.asset(
              AppImagePath.player_free,
              width: 46.w,
              height: 14.w,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuessLikeCell(VideoBaseModel model) {
    final isAd = model.isAd;
    final img = isAd ? model.ad?.adImage ?? '' : model.hCover;
    final title = isAd ? model.ad?.adName ?? '' : model.title ?? '';

    final itemW = (1.sw - 32.w) / 2.0;
    final itemH = 92.w;
    return Column(
      children: [
        Container(
          width: itemW,
          height: itemH,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.w)),
          child: Stack(
            children: [
              Positioned.fill(
                  child: ImageView(src: img, width: itemW, height: itemH)),
              Positioned(
                left: 0,
                bottom: 0,
                right: 0,
                height: 20.w,
                child: Container(
                  width: double.infinity,
                  height: 20.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImagePath.icons_ic_gradient),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        5.w.verticalSpace,
        SizedBox(
          width: (1.sw - 32.w) / 2.0,
          child: Text(
            title,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: kTextStyle(Colors.white, fontsize: 13.w),
          ),
        )
      ],
    ).onTap(() {
      if (isAd) {
        if (model.ad != null) {
          kAdjump(model.ad!);
        }
      } else {
        _.fetchVideoDetailById(model.videoId ?? 0);
      }
    });
  }

  Widget _buildAdItem({
    required AdInfoModel e,
    required double itemW,
  }) {
    return SizedBox(
      width: itemW,
      child: Column(
        children: [
          ImageView(
            src: e.adImage ?? '',
            width: itemW,
            height: itemW,
            borderRadius: BorderRadius.circular(4.w),
          ),
          3.verticalSpace,
          SizedBox(
            width: itemW,
            child: TextView(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                text: e.adName ?? '',
                color: Colors.white.withValues(alpha: 0.6),
                fontSize: 11.w),
          ),
        ],
      ),
    ).onTap(() => kAdjump(e));
  }

  ///顶部广告
  _buildAds() {
    final gap = 10.w;
    final itemW = (Get.width - 14.w * 2 - gap * 5) / 6.0;
    return SliverToBoxAdapter(
      child: SizedBox(
        height: itemW + 20.w,
        child: ListView.builder(
          itemBuilder: (context, index) =>
              _buildAdItem(e: ads[index], itemW: itemW).marginRight(gap),
          itemCount: ads.length,
          scrollDirection: Axis.horizontal,
        ),
      ),
    );
    // return Wrap(
    //   runSpacing: gap,
    //   spacing: gap,
    //   children: ads.map((e) => _buildAdItem(e: e, itemW: itemW)).toList(),
    // );
  }

  @override
  Widget build(Object context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: CustomScrollView(
        slivers: [
          5.verticalSpace.sliverBox,
          if (_hasAds) _buildAds(),

          ///下载体验广告
          const DownloadAd().sliverBox,
          10.verticalSpace.sliverBox,

          ///标题
          Text(
            _.currentVideo.title ?? '',
            style: kTextStyle(Colors.white,
                fontsize: 15.w, weight: FontWeight.w500),
          ).sliverBox,
          10.verticalSpace.sliverBox,
          if (hasTags)
            Wrap(
              spacing: 10.w,
              runSpacing: 5.w,
              children: tags
                  .map((e) => Text(
                        "#${e.tagsTitle}",
                        style: kTextStyle(
                          const Color(0xffff9000),
                          fontsize: 14.w,
                        ),
                      ).onTap(() => Get.toTagVideos(e, short: false)))
                  .toList(),
            ).sliverBox,
          if (hasTags) 10.verticalSpace.sliverBox,
          //播放次数
          TextView(
            text: '${Utils.numFmtCh(_.currentVideo.fakeWatchNum ?? 0)}次播放',
            style: kTextStyle(Colors.white.withOpacity(0.6), fontsize: 12.w),
          ).sliverBox,
          10.verticalSpace.sliverBox,
          //底部2个按钮
          _buildBottomBtns().sliverBox,
          12.verticalSpace.sliverBox,
          //广告
          const CommonAd().sliverBox,
          15.verticalSpace.sliverBox,
          if (_.guessLikeItems.isNotEmpty)
            Text('站长推荐',
                    style: kTextStyle(Colors.white,
                        fontsize: 16.w, weight: FontWeight.w600))
                .sliverBox,
          if (_.guessLikeItems.isNotEmpty) 10.verticalSpace.sliverBox,
          if (_.guessLikeItems.isNotEmpty)
            HeightedGridView.sliver(
              crossAxisCount: 2,
              itemCount: _.guessLikeItems.length,
              itemBuilder: (ctx, i) {
                final model = _.guessLikeItems[i];
                return _buildGuessLikeCell(model);
              },
              rowMainAxisAlignment: MainAxisAlignment.start,
              columnSpacing: 8.w,
              rowSepratorBuilder: (context, index) => SizedBox(height: 8.w),
              noData: false,
            ),
        ],
      ).paddingHorizontal(12.w),
    );
  }
}
