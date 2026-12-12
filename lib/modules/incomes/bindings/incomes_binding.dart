import 'package:get/get.dart';
import '../controllers/incomes_controller.dart';
import '../repositories/income_repository.dart';

class IncomesBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<IIncomeRepository>()) {
      Get.lazyPut<IIncomeRepository>(() => IncomeRepository(), fenix: true);
    }
    if (!Get.isRegistered<IncomesController>()) {
      Get.lazyPut<IncomesController>(() => IncomesController(), fenix: true);
    }
  }
}
