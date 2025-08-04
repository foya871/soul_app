part of 'api.dart';

///游戏
extension ApiGame on _Api {
  /// 获取分类
  Future<List<GameClassifyModel>> getGameClassify() async {
    try {
      final response = await httpInstance.get(
        url: 'adultgame/getGameCollection',
        complete: GameClassifyModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取游戏列表
  Future<List<GameModel>> getGameList({
    required int page,
    int gameCollectionId = 0,
    int hostType = 0,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'adultgame/getGameList',
        queryMap: {
          'page': page,
          if (gameCollectionId != 0) 'gameCollectionId': gameCollectionId,
          if (gameCollectionId != 0) 'hostType': hostType,
          'pageSize': pageSize,
        },
        complete: GameModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取游戏详情
  Future<GameModel?> getGameDetails(int gameId) async {
    try {
      final response = await httpInstance.get(
        url: 'adultgame/gameDetail',
        queryMap: {'id': gameId},
        complete: GameModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  /// 收藏和取消收藏
  /// [favorite] 1为收藏，0为取消收藏
  Future<bool> gameFavoriteOrCancel(int gameId, int favorite) async {
    try {
      await httpInstance.post(
        url: 'adultgame/favoriteGame',
        body: {'gameId': gameId, 'type': favorite},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///购买游戏
  Future<GameModel?> buyGame(int gameId) async {
    try {
      final response = await httpInstance.post(
        url: 'adultgame/buyGame',
        body: {'gameId': gameId},
        complete: GameModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }
}
