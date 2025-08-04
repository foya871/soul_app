///接口过滤白名单 鉴权
abstract class ApiWhiteList {
  static List<String> get whiteList => [
        'user/v1/key',
        // 'user/v1/account/login',
        'user/v1/refresh',
        // 'user/v1/register',
        'user/v1/traveler'
      ];
}
