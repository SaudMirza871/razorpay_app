import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'app/modules/paymentget/views/paymentget_view.dart';
import 'app/routes/app_pages.dart';

void main() {
  runApp(
    GetMaterialApp(
      title: "Application",
      home: PaymentgetView(),
    ),
  );
}
