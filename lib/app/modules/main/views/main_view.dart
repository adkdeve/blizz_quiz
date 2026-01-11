import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/bottom_navbar.dart';
import '../controllers/main_controller.dart';

class MainView extends GetView<MainController> {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
      bottomNavigationBar: Obx(
            () => BottomNavBar(
          activeScreen: controller.activeScreen.value,
          onNavigate: controller.onNavigate,
        ),
      ),
    );
  }
}
