/*
 * @Author: wangdazhuang
 * @Date: 2025-02-19 09:03:23
 * @LastEditTime: 2025-02-20 16:03:44
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /soul_app/lib/views/mine/favorite/views/favorite_page_tab.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../utils/color.dart';
import 'mine_favorite_comics_page.dart';
import 'mine_favorite_dynamic_page.dart';
import 'mine_favorite_fiction_page.dart';
import 'mine_favorite_game_page.dart';
import 'mine_favorite_page.dart';

class FavoriteTabPage extends StatelessWidget {
  FavoriteTabPage({super.key});

  final List tabs = [
    '长视频',
    '短视频',
    '帖子',
    '漫画',
    '游戏',
    '小说',
  ];

  Widget initList(String v) {
    return MineFavoritePage(title: v);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: TabBarView(
          children: [
            const MineFavoritePage(
              title: "长视频",
            ),
            const MineFavoritePage(
              title: "短视频",
            ),
            MineFavoriteDynamicPage(),
            // MineFavoriteAnimationPage(),
            MineFavoriteComicsPage(),
            MineFavoriteGamePage(),
            MineFavoriteFictionPage(),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: Text("我的喜欢",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.hexColor("#ffffff"),
            fontSize: 18.w,
            fontWeight: FontWeight.w600,
          )),
      bottom: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: TabBar(
              tabAlignment: TabAlignment.center,
              isScrollable: true,
              labelColor: COLOR.hexColor('#ffffff'),
              unselectedLabelColor: COLOR.hexColor('#ffffff'),
              indicatorColor: COLOR.hexColor('ff9000'),
              labelStyle:
                  TextStyle(fontSize: 14.w, fontWeight: FontWeight.w600),
              unselectedLabelStyle:
                  TextStyle(fontSize: 14.w, fontWeight: FontWeight.w600),
              dividerColor: Colors.transparent,
              indicatorPadding: EdgeInsets.only(bottom: 2.w),
              indicator: EasyFixedIndicator(
                  color: COLOR.hexColor('65d1cc'),
                  width: 20.w,
                  height: 3.w,
                  borderRadius: BorderRadius.circular(2)),
              tabs: tabs.map((v) => Tab(text: v)).toList())),
    );
  }
}
