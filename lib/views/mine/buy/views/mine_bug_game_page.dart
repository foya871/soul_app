import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:soul_app/utils/extension.dart';
import '../../../../components/app_bar/app_bar_view.dart';
import '../../../../components/app_bg_view.dart';
import '../../../../components/base_refresh/base_refresh_widget.dart';
import '../../../../components/image_view.dart';
import '../../../../components/no_more/no_data.dart';
import '../../../../components/text_view.dart';
import '../../../../model/game/game_model.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/color.dart';
import '../../../../utils/utils.dart';
import '../../../entertainment/game/game_page_controller.dart';
import '../controllers/mine_buy_game_controller.dart';

//我购买的游戏
class MineBugGamePage extends StatefulWidget {
  const MineBugGamePage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _MineBugGamePageState createState() => _MineBugGamePageState();
}

class _MineBugGamePageState extends State<MineBugGamePage> {
  final controller = Get.find<MineBuyGameController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161616,
      appBar: AppBarView(
        title: TextView(
          text: "解锁游戏",
          color: Colors.white,
        ),
      ),
      body: buildView(context),
    );
  }

  Widget buildView(BuildContext context) {
    return BaseRefreshWidget(
      controller,
      child: PagedGridView<int, GameModel>(
        padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
        addAutomaticKeepAlives: true,
        pagingController: controller.pagingControllers,
        builderDelegate: PagedChildBuilderDelegate<GameModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) => _buildItemView(item)),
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
