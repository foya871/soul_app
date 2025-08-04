import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:soul_app/components/comics_cell/comics_cell.dart';
import '../../../../components/base_refresh/base_refresh_widget.dart';
import '../../../../components/community_cell/community_cell.dart';
import '../../../../components/no_more/no_data.dart';
import '../../../../model/comics/comics_station_model/comics_base_list.dart';
import '../../../../model/community/community_model.dart';
import '../controllers/mine_favorite_comics_controller.dart';
import '../controllers/mine_favorite_fiction_controller.dart';

//我的喜欢漫画
class MineFavoriteComicsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MineFavoriteComicsController>();
    return BaseRefreshWidget(
      controller,
      child: PagedGridView<int, ComicsBaseList>(
        padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
        addAutomaticKeepAlives: true,
        pagingController: controller.pagingControllers,
        builderDelegate: PagedChildBuilderDelegate<ComicsBaseList>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) => ComicsCell(
                  comicsTitle: item.comicsTitle ?? "",
                  coverImg: item.coverImg ?? "",
                  comicsId: item.comicsId ?? 0,
                )),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          mainAxisSpacing: 10.w,
          crossAxisSpacing: 8.w,
          crossAxisCount: 3,
          childAspectRatio: 0.58,
        ),
      ),
    );
  }
}
