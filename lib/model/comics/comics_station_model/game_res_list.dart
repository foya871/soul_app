import 'package:json2dart_safe/json2dart.dart';

class GameResList {
  int? buyNum;
  String? cheatNum;
  int? cheatNumPrice;
  String? coverPicture;
  String? downUrl;
  List<int>? gameCollectionIds;
  int? gameId;
  String? gameIntroduction;
  String? gameLastVersion;
  String? gameName;
  String? gameVersion;
  bool? hasCheatNum;
  List<int>? hostType;
  bool? isFavorite;
  bool? isLock;
  bool? isLockCheatNum;
  String? pcDownUrl;
  int? priceGold;
  List<String>? publicityList;
  String? tag;

  GameResList({
    this.buyNum,
    this.cheatNum,
    this.cheatNumPrice,
    this.coverPicture,
    this.downUrl,
    this.gameCollectionIds,
    this.gameId,
    this.gameIntroduction,
    this.gameLastVersion,
    this.gameName,
    this.gameVersion,
    this.hasCheatNum,
    this.hostType,
    this.isFavorite,
    this.isLock,
    this.isLockCheatNum,
    this.pcDownUrl,
    this.priceGold,
    this.publicityList,
    this.tag,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('buyNum', this.buyNum)
      ..put('cheatNum', this.cheatNum)
      ..put('cheatNumPrice', this.cheatNumPrice)
      ..put('coverPicture', this.coverPicture)
      ..put('downUrl', this.downUrl)
      ..put('gameCollectionIds', this.gameCollectionIds)
      ..put('gameId', this.gameId)
      ..put('gameIntroduction', this.gameIntroduction)
      ..put('gameLastVersion', this.gameLastVersion)
      ..put('gameName', this.gameName)
      ..put('gameVersion', this.gameVersion)
      ..put('hasCheatNum', this.hasCheatNum)
      ..put('hostType', this.hostType)
      ..put('isFavorite', this.isFavorite)
      ..put('isLock', this.isLock)
      ..put('isLockCheatNum', this.isLockCheatNum)
      ..put('pcDownUrl', this.pcDownUrl)
      ..put('priceGold', this.priceGold)
      ..put('publicityList', this.publicityList)
      ..put('tag', this.tag);
  }

  GameResList.fromJson(Map<String, dynamic> json) {
    this.buyNum = json.asInt('buyNum');
    this.cheatNum = json.asString('cheatNum');
    this.cheatNumPrice = json.asInt('cheatNumPrice');
    this.coverPicture = json.asString('coverPicture');
    this.downUrl = json.asString('downUrl');
    this.gameCollectionIds = json.asList<int>('gameCollectionIds');
    this.gameId = json.asInt('gameId');
    this.gameIntroduction = json.asString('gameIntroduction');
    this.gameLastVersion = json.asString('gameLastVersion');
    this.gameName = json.asString('gameName');
    this.gameVersion = json.asString('gameVersion');
    this.hasCheatNum = json.asBool('hasCheatNum');
    this.hostType = json.asList<int>('hostType');
    this.isFavorite = json.asBool('isFavorite');
    this.isLock = json.asBool('isLock');
    this.isLockCheatNum = json.asBool('isLockCheatNum');
    this.pcDownUrl = json.asString('pcDownUrl');
    this.priceGold = json.asInt('priceGold');
    this.publicityList = json.asList<String>('publicityList');
    this.tag = json.asString('tag');
  }

  static GameResList toBean(Map<String, dynamic> json) =>
      GameResList.fromJson(json);
}
