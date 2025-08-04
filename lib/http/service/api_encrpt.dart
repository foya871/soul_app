import 'dart:convert';

import 'package:encrypt/encrypt.dart';
import 'package:get/get.dart';

import '../../services/storage_service.dart';

abstract class ApiEncrypt {
  ///加密api
  static String _encApi(String source) {
    final apiKey = Get.find<StorageService>().apiEncKey;
    assert(apiKey != null && apiKey.isNotEmpty == true,
        'api encKey can not be null');
    final key = Key.fromUtf8(apiKey!);
    // final iv = IV.fromUtf8(source);
    final encrypter = Encrypter(AES(key, mode: AESMode.ecb)).encrypt(source);
    return encrypter.base64;
  }

  ///生成加密参数
  static Map<String, dynamic> encApiBodyParamaters(Map body) {
    final source = jsonEncode(body);
    final apiEnc = _encApi(source);
    final localStore = Get.find<StorageService>();
    final key = localStore.apiEncKey ?? '';
    return {
      'encryptedData': apiEnc,
      'key': key,
    };
  }
}
