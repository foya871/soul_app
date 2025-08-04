import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../../../components/base_refresh/base_refresh_widget.dart';
import '../../../../components/community_cell/community_cell.dart';
import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../model/community/community_model.dart';
import '../../../../utils/color.dart';
import '../controllers/mine_favorite_dynamic_controller.dart';

//我的喜欢帖子
class MineFavoriteDynamicPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MineFavoriteDynamicController>();
    return BaseRefreshWidget(
      controller,
      child: PagedListView.separated(
        pagingController: controller.pagingControllers,
        padding: EdgeInsets.only(top: 8.w),
        builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
          firstPageProgressIndicatorBuilder: (context) =>
          const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) => CommunityCell(model: item),
        ),
        separatorBuilder: (context, index) =>
            Container(height: 5.w, color: COLOR.white.withOpacity(0.3)),
      ),
    );
  }
}
