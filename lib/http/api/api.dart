import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/pay/model/pay_link_model.dart';
import 'package:soul_app/components/pay/model/recharge_request_model.dart';
import 'package:soul_app/components/pay/model/vip_gold_type_model.dart';

import 'package:soul_app/model/blogger_base_model.dart';
import 'package:soul_app/model/attention/attenion_models.dart';

import 'package:soul_app/model/blogger/blogger_video_collection.dart';
import 'package:soul_app/model/community/community_classify_model.dart';
import 'package:soul_app/model/community/community_date_model.dart';
import 'package:soul_app/model/community/original_publish_model.dart';
import 'package:soul_app/model/community/original_purchase_model.dart';
import 'package:soul_app/model/lives_model.dart';

import 'package:soul_app/model/mine/fans_club_model.dart';
import 'package:soul_app/model/mine/system_notice_model.dart';
import 'package:soul_app/model/mine/withdraw_config_model.dart';
import 'package:soul_app/services/storage_service.dart';

import 'package:soul_app/utils/logger.dart';

import '../../model/ai/ai_models.dart';
import '../../model/classify/classify_models.dart';
import '../../model/comics/comics_station_model/comics_base_list.dart';
import '../../model/comment/comment_model.dart';
import '../../model/community/city_list_model.dart';
import '../../model/community/community_model.dart';
import '../../model/content_model.dart';
import '../../model/deduct/deduct_models.dart';
import '../../model/exchange_model.dart';
import '../../model/game/game_classify_model.dart';
import '../../model/game/game_model.dart';
import '../../model/message/mine_message_model.dart';
import '../../model/mine/buy_dynamic.dart';
import '../../model/mine/group_members_model.dart';
import '../../model/mine/profit_dynamic_item_model.dart';
import '../../model/mine/profit_total_model.dart';
import '../../model/mine/publications_posts_model.dart';
import '../../model/mine/record_model.dart';
import '../../model/mine/resource_model.dart';
import '../../model/mine/service_model.dart';
import '../../model/mine/share_link_model.dart';
import '../../model/mine/share_record_model.dart';
import '../../model/mine/spread_user_model.dart';
import '../../model/novel/novel_chapters_details_model.dart';
import '../../model/novel/novel_classify_model.dart';
import '../../model/novel/novel_details_model.dart';
import '../../model/novel/novel_model.dart';
import '../../model/novel/novel_tag_model.dart';
import '../../model/play/cdn_model.dart';
// import '../../model/play/time_discount_model.dart';
import '../../model/play/video_detail_model.dart';
import '../../model/station_model.dart';
import '../../model/tag/tags_model.dart';
import '../../model/tag/tags_top_model.dart';
import '../../model/video_actress_model.dart';
import '../../model/video_base_model.dart';
import '../../utils/consts.dart';
import '../../utils/enum.dart';
import '../service/api_code.dart';
import '../service/base_repsponse_model.dart';
import '../service/api_service.dart';

part 'api_ai.dart';

part 'api_classify.dart';

part 'api_collection.dart';

part 'api_community.dart';

part 'api_content.dart';

part 'api_mine.dart';

part 'api_short_player.dart';

part 'api_sys.dart';

part 'api_user.dart';

part 'api_video.dart';

part 'api_live.dart';

part 'api_novel.dart';

part 'api_game.dart';

class _Api {}

// ignore: non_constant_identifier_names
final Api = _Api();
