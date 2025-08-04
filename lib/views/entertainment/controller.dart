import 'package:get/get.dart';

class EntertainmentController extends GetxController {
  static const String comics = "H漫画";
  static const String adultNovel = "成人小说";
  static const String adultGame = "成人游戏";
  static const String ai = "成人AI";

  final List<String> entertainmentTabList = [
    comics,
    adultGame,
    adultNovel,
    ai,
  ];
}
