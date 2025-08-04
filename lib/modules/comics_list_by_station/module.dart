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
import 'package:soul_app/utils/enum.dart';

class ComicsListByStationModule extends StatefulWidget {
  const ComicsListByStationModule(
      {super.key, required this.stationId, required this.orderType});

  final int stationId;
  final int orderType;

  @override
  State<ComicsListByStationModule> createState() =>
      _ComicsListByStationModuleState();
}

class _ComicsListByStationModuleState extends State<ComicsListByStationModule> {
  final PagingController<int, ComicsCellModel?> pagingController =
      PagingController(firstPageKey: 0);

  int interval = 0;

  @override
  void initState() {
    super.initState();
    interval = adHelper.getInsertWeight(AdApiType.THREE_COLUMN_WATERFALL_VERTICAL);

    pagingController.addPageRequestListener((pageKey) {
      _fetchComicsList(pageKey + 1);
    });
  }

  Future<void> _fetchComicsList(int page) async {
    try {
      final List<ComicsCellModel>? response = await httpInstance.get(
          url: "comics/station/getStationComicsMore",
          complete: ComicsCellModel.fromJson,
          queryMap: {
            "stationId": widget.stationId,
            "page": page,
            "pageSize": 10,
            "orderType": widget.orderType,
          });

      if (response != null && response.isNotEmpty && response.length == 10) {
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
