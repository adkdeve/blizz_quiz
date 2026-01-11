import 'package:blizz_app/app/modules/main/news/controllers/news_detail_controller.dart';
import 'package:get/get.dart';

import '../controllers/news_controller.dart';

class NewsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NewsController>(
      () => NewsController(),
    );
    Get.lazyPut<NewsDetailController>(
      () => NewsDetailController(),
    );
  }
}
