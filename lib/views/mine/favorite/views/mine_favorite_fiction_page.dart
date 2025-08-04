import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../../../components/base_refresh/base_refresh_widget.dart';
import '../../../../components/community_cell/community_cell.dart';
import '../../../../components/no_more/no_data.dart';
import '../../../../model/community/community_model.dart';
import '../../../../model/novel/novel_model.dart';
import '../../../entertainment/novel/novel_item_view.dart';
import '../controllers/mine_favorite_fiction_controller.dart';

//我的喜欢小说
class MineFavoriteFictionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MineFavoriteFictionController>();
    return BaseRefreshWidget(
      controller,
      child: PagedGridView<int, NovelModel>(
        padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
        addAutomaticKeepAlives: true,
        pagingController: controller.pagingControllers,
        builderDelegate: PagedChildBuilderDelegate<NovelModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) =>
              NovelItemView(
                fictionId: item.fictionId ?? 0,
                novelName: item.fictionTitle ?? "小说名字",
                coverImage: item.coverImg ?? '',
              ),
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 8.w,
            crossAxisCount: 3,
            childAspectRatio: 0.5),
      ),
    );
  }
}
