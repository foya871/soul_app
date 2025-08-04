/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-23 14:22:34
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-20 10:57:42
 * @FilePath: /soul_app/lib/http/api/login.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:async';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:soul_app/components/ad/ad.dart';
import 'package:soul_app/http/service/api_service.dart';
import 'package:soul_app/model/user/user_info_model.dart';
import 'package:soul_app/services/storage_service.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' hide Response;
import 'package:soul_app/utils/logger.dart';

import '../service/api_encrpt.dart';

//登录
Future<bool> login(String deviceId) async {
  String? params;
  if (kIsWeb) {
    var ppp = Uri.base.queryParameters;
    params = jsonEncode(ppp).toString();
  } else {
    final text = await Clipboard.getData(Clipboard.kTextPlain);
    final content = text?.text;
    if (content != null && content.isNotEmpty) {
      logger.d('text from paste board >>> $content');
    }
    params = content;
  }
  final body = {
    "deviceId": deviceId,
    'code': params,
    'chCode': const String.fromEnvironment('CHANNEL'),
  };
  final localStore = Get.find<StorageService>();
  try {
    UserInfo? resp = await httpInstance.post<UserInfo>(
        url: "user/v1/traveler",
        body: ApiEncrypt.encApiBodyParamaters(body),
        complete: UserInfo.fromJson);
    if (resp == null || resp.token?.isEmpty == true) return false;
    localStore.saveUserInfo(resp);
    return true;
  } catch (_) {
    return false;
  }
}

//拉取广告
Future<bool> fecthAllAds() async {
  try {
    List<AdInfoModel>? ads = await httpInstance.get(
      url: 'all/ad/place/list',
      complete: AdInfoModel.fromJson,
    );
    if (ads == null) return false;
    final localStore = Get.find<StorageService>();
    await localStore.saveAds(ads);
    return true;
  } catch (e) {
    return false;
  }
}
///401的捕获时该调用
Future<String?> fetchRefreshToken() async {
  final refreshToken = Get.find<StorageService>().refreshToken ?? '';
  assert(refreshToken.isNotEmpty, 'refreshToken can not be null !');
  final local = Get.find<StorageService>();
  if (refreshToken.isEmpty) {
    final did = local.deviceId ?? '';
    if (did.isNotEmpty) await login(did);
    return null;
  }
  try {
    final resp = await httpInstance.post(url: 'user/v1/refresh', body: {
      'refreshToken': refreshToken,
    });
    if (resp is Map) {
      final value = resp['accessToken'];
      if (value is String && value.isNotEmpty) {
        ///存储
        await local.updateAccessToken(value);
      }
      return value;
    }
    return null;
  } catch (_) {
    return null;
  }
}

Future<String?> fetchApiEncKey() async {
  try {
    final resp = await httpInstance.get(url: 'user/v1/key');
    if (resp is Map) {
      final key = resp['key'];
      if (key is String && key.isNotEmpty) {
        ///存储
        Get.find<StorageService>().updateApiEncKey(key);
      }
      return key;
    }
    return null;
  } catch (_) {
    return null;
  }
}
