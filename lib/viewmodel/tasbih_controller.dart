import 'package:get/get.dart';

class TasbihController extends GetxController {
  // Variabel 'counter' dibuat reaktif dengan .obs
  var counter = 0.0.obs;
  // Variabel 'progress' juga dibuat reaktif
  var progress = 0.0.obs;
  
  final double maxCount = 33.0;

  void incrementCounter() {
    if (counter.value < maxCount) {
      counter.value++;
      // Progress dihitung dari nilai counter yang baru
      progress.value = (counter.value / maxCount); // Langsung jadi nilai 0.0 - 1.0
    }
  }

  void resetCounter() {
    counter.value = 0.0;
    progress.value = 0.0;
  }
}