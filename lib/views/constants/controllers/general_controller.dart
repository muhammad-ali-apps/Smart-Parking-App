import 'package:get/get.dart';

class GeneralController extends GetxController {
  final RxInt _currentIndex = 0.obs;
  int get currentIndex => _currentIndex.value;
  set currentIndex(int value) => _currentIndex.value = value;

  void onBottomBarTapped(int index) {
    _currentIndex.value = index;
  }
}
