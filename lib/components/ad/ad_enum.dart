///所有项目通用广告枚举
enum AdApiType {
  INVALID(""),
  START("START"), // 启动页  ("750*1624 / 750*806 / 750*533")
  START_POP_UP("START_POP_UP"), // 启动弹框  ("660*300")
  INDEX_POP_ICON("INDEX_POP_ICON"), // 弹窗九宫格图标  ("150*150")
  INSERT_IMAGE("INSERT_IMAGE"), // 插入广告  ("710*200")
  ONE_COLUMN_WATERFALL_VERTICAL(
      "ONE_COLUMN_WATERFALL_VERTICAL"), // 单列瀑布流横版广告  ("710*400")
  PLAY_PAGE_THUMBNAIL("PLAY_PAGE_THUMBNAIL"), // 播放页小图  ("300*60")
  TEXT("TEXT"), // 文字广告  ("配置最多4个字")
  FLOATING_ICON_BOTTOM_RIGHT(
      "FLOATING_ICON_BOTTOM_RIGHT"), // 悬浮图标文字广告  ("150*150")
  LONG_VIDEO_PAUSE("LONG_VIDEO_PAUSE"), // 播放页暂停广告  ("348*196")
  INSERT_ICON("INSERT_ICON"), // 插入图标广告  ("150*150")
  TOP_BANNER("TOP_BANNER"), // 顶部横版banner  ("710*400")
  TWO_COLUMN_WATERFALL_VERTICAL(
      "TWO_COLUMN_WATERFALL_VERTICAL"), // 两列瀑布流竖版广告  ("348*486")
  LONG_VIDEO_PLAY_START("LONG_VIDEO_PLAY_START"), // 播放页开头广告  ("750*460")
  THREE_COLUMN_WATERFALL_VERTICAL(
      "THREE_COLUMN_WATERFALL_VERTICAL"), // 三列瀑布流竖版广告  ("230*320")
  NAV_ICON("NAV_ICON"), // 福利图标广告  ("150*150")
  VIDEO_COMMENT_TEXT("VIDEO_COMMENT_TEXT"), // 视频评论区文字广告2000
  COMMENT_TEXT("COMMENT_TEXT"), // 评论区文字广告2000
  ;

  final String name;

  const AdApiType(this.name);
}

///广告展示类型
enum AdShowType {
  single("single"), // 单个广告
  multiple("multiple"), // 多个广告
  insert("insert"), // 插入广告
  ;

  final String type;

  const AdShowType(this.type);
}
