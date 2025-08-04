import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:soul_app/components/ad/ad.dart';
import 'package:soul_app/components/ad_banner/insert_ad.dart';
import 'package:soul_app/components/comics_cell/comics_cell.dart';
import 'package:soul_app/components/no_more/no_data.dart';
import 'package:soul_app/components/no_more/no_more.dart';
import 'package:soul_app/http/service/api_service.dart';
import 'package:soul_app/model/comics/comics_cell_model/comics_cell_model.dart';

class ComicsListByClassifyModule extends StatefulWidget {
  const ComicsListByClassifyModule({
    super.key,
    required this.classId,
  });
  final int classId;

  @override
  State<ComicsListByClassifyModule> createState() =>
      _ComicsListByClassifyModuleState();
}

class _ComicsListByClassifyModuleState
    extends State<ComicsListByClassifyModule> {
  final PagingController<int, ComicsCellModel?> pagingController =
      PagingController(firstPageKey: 0);

  int interval = 0;

  @override
  void initState() {
    super.initState();

    ///广告
    interval = adHelper.getInsertWeight(AdApiType.THREE_COLUMN_WATERFALL_VERTICAL);
    pagingController.addPageRequestListener((pageKey) {
      _fetchComicsList(pageKey + 1);
    });
  }

  Future<void> _fetchComicsList(int page) async {
    try {
      final List<ComicsCellModel>? response = await httpInstance.post(
          url: "comics/base/findList",
          complete: ComicsCellModel.fromJson,
          body: {
            "classId": widget.classId,
            "page": page,
            "pageSize": 20,
          });

      if (response != null && response.isNotEmpty && response.length == 20) {
        List<ComicsCellModel?> list = [];
        for (int i = 0; i < response.length; i++) {
          // 添加小说
          list.add(response[i]);
          if (interval != 0 && (i + 1) % interval == 0) {
            list.add(null);
          }
        }
        pagingController.appendPage(list, page + 1);
      } else {
        pagingController.appendLastPage(response ?? []);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return PagedMasonryGridView(
      pagingController: pagingController,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.w),
      builderDelegate: PagedChildBuilderDelegate<ComicsCellModel?>(
        itemBuilder: (context, item, index) => item == null
            ? InsertAd(
                adress: AdApiType.THREE_COLUMN_WATERFALL_VERTICAL,
                height: 180.w,
              )
            : ComicsCell(
                comicsTitle: item.comicsTitle ?? "",
                coverImg: item.coverImg ?? "",
                comicsId: item.comicsId ?? 0,
              ),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
      ),
      gridDelegateBuilder: (int childCount) =>
          const SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3),
      mainAxisSpacing: 10.w,
      crossAxisSpacing: 7.w,
      showNoMoreItemsIndicatorAsGridChild: false,
      showNewPageErrorIndicatorAsGridChild: false,
      showNewPageProgressIndicatorAsGridChild: false,
    );
  }
}
