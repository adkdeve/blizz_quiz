import 'package:blizz_app/app/modules/main/support/controllers/support_chat_controller.dart';
import 'package:get/get.dart';
import '../controllers/support_controller.dart';

class SupportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SupportController>(
      () => SupportController(),
    );
    Get.lazyPut<SupportChatController>(
      () => SupportChatController(),
    );
  }
}
