import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../components/base_refresh/base_refresh_page_counter.dart';
import '../../../../http/api/api.dart';
import '../../../../model/comics/comics_station_model/comics_base_list.dart';
import '../../../../model/community/community_model.dart';
import '../../../../model/video_base_model.dart';
import 'package:soul_app/components/base_refresh/base_refresh_controller.dart';

class MineFavoriteComicsController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, ComicsBaseList> pagingControllers =
      PagingController(firstPageKey: 1);


  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getUserFavoriteComicsList(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getUserFavoriteComicsList();
  }

  Future<IndicatorResult> getUserFavoriteComicsList({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingControllers.refresh();
      }
      final response = await Api.getUserFavoriteComicsList(
        page: page,
        pageSize: 20,
      );
      if (response!.isNotEmpty) {
        pagingControllers.appendPage(response, page);
        return IndicatorResult.success;
      } else {
        if (isRefresh) {
          pagingControllers.appendLastPage([]);
          return IndicatorResult.success;
        } else {
          pagingControllers.appendLastPage([]);
          return IndicatorResult.noMore;
        }
      }
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
