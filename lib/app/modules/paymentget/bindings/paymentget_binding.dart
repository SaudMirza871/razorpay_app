import 'package:get/get.dart';

import '../controllers/paymentget_controller.dart';

class PaymentgetBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentgetController>(
      () => PaymentgetController(),
    );
  }
}
