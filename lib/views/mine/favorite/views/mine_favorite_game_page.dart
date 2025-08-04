import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:soul_app/utils/extension.dart';
import '../../../../components/app_bg_view.dart';
import '../../../../components/base_refresh/base_refresh_widget.dart';
import '../../../../components/community_cell/community_cell.dart';
import '../../../../components/image_view.dart';
import '../../../../components/no_more/no_data.dart';
import '../../../../components/short_widget/video_base_cell.dart';
import '../../../../components/text_view.dart';
import '../../../../model/community/community_date_model.dart';
import '../../../../model/community/community_model.dart';
import '../../../../model/game/game_model.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/color.dart';
import '../../../../utils/utils.dart';
import '../../../douyin/short_video_list_cell.dart';
import '../../../entertainment/game/game_page_controller.dart';
import '../controllers/mine_favorite_game_controller.dart';

//我的喜欢游戏
class MineFavoriteGamePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MineFavoriteGameController>();
    return BaseRefreshWidget(
      controller,
      child: PagedGridView<int, GameModel>(
        padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
        addAutomaticKeepAlives: true,
        pagingController: controller.pagingControllers,
        builderDelegate: PagedChildBuilderDelegate<GameModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) =>
          _buildItemView(item)
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 8.w,
            crossAxisCount: 1,
            childAspectRatio: 163 / 150),
      ),
    );
  }
  _buildItemView(GameModel item) {
    final controller = Get.find<GamePageController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 186.w,
          child: Stack(
            children: [
              ImageView(
                src: item.coverPicture ?? '',
                width: double.infinity,
                height: 186.w,
                fit: BoxFit.fill,
                borderRadius: BorderRadius.circular(6.w),
              ),
              Positioned(
                top: 0.w,
                left: 0.w,
                right: 0.w,
                child: Row(
                  children: [
                    AppBgView(
                      height: 24.w,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(6.w),
                        bottomRight: Radius.circular(6.w),
                      ),
                      backgroundColor: Colors.grey.withValues(alpha: 0.4),
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      text: '${Utils.numFmt(item.buyNum ?? 0)}解锁',
                      textSize: 11.sp,
                      textColor: COLOR.white,
                    ),
                    const Spacer(),
                    if (item.hostType != null && item.hostType!.isNotEmpty)
                      AppBgView(
                        height: 24.w,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(6.w),
                          bottomLeft: Radius.circular(6.w),
                        ),
                        backgroundColor: COLOR.color_FF9000,
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        text: controller.getHotType(item.hostType ?? []),
                        textSize: 11.sp,
                        textColor: COLOR.white,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        8.verticalSpace,
        TextView(
          text: item.gameName ?? '',
          color: COLOR.white,
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
      ],
    ).onOpaqueTap(() =>
        Get.toNamed(Routes.engagementGameDetail, arguments: item.gameId ?? 0));
  }
}
