import 'package:get/get.dart';
import '../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../http/api/api.dart';
import '../../../model/classify/classify_models.dart';
import '../../../model/tag/tags_model.dart';
import '../../../model/tag/tags_top_model.dart';
import '../../../utils/utils.dart';
import '../../shi_pin/common/shi_pin_tab/shi_pin_tab_videos_controller.dart';
import 'package:soul_app/components/base_refresh/base_refresh_controller.dart';

const _useObs = true;

class AllTagsPageController extends BaseRefreshSimpleController<TagsModel> {
  late final ClassifyModel classify;
  late final ShiPinTabVideosController shiPinTabVideosController;
  RxInt selectedIndex = 0.obs;
  late RxList<ClassifyItem> tagsTopFutureList = <ClassifyItem>[].obs;

  @override
  bool get useObs => _useObs;

  @override
  Future<List<TagsModel>?> dataFetcher(int page, {required bool isRefresh}) {
    return Api.fetchVideoTagsByClassify(classifyId: classify.classifyId);
  }

  @override
  bool noMoreChecker(List<TagsModel> resp) => false;

  @override
  void onInit() {
    classify = Utils.asType<ClassifyModel>(Get.arguments?['classify'])!;
    shiPinTabVideosController = (Get.arguments?['shipintabvideoscontroller'])!;
    super.onInit();
    fetchData();
  }

  Future<void> fetchData() async {
    try {
      // 等待 Future 完成并获取结果
      tagsTopFutureList.value = await Api.fetchClassifyList(classify.classifyId);
      // 现在可以使用 tagsTopFutureList
    } catch (e) {
    }
  }
}
