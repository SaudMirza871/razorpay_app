import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/paymentget_controller.dart';

class PaymentgetView extends GetView<PaymentgetController> {
  PaymentgetView({Key? key}) : super(key: key);
  PaymentgetController paymentgetController = Get.put(PaymentgetController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text('PaymentgetView'),
          centerTitle: true,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 160,),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    controller: paymentgetController.amountController,
                    decoration: InputDecoration(
                        hintText: "Enter Your Amount"
                    ),
                  ),
                ),
                CupertinoButton(
                  color: Colors.grey,
                    child: Text("Pay Amount"),
                    onPressed: (){
                      var options = {
                        'key': "rzp_test_A5QODg0i1ZNNJk",
                        'amount': (int.parse(paymentgetController.amountController.text) * 100).toString(),
                        'name': 'Code With Mirza.',
                        // 'order_id': 'order_EMBFqjDHEEn80l',
                        'description': 'Demo',
                        'timeout': 300, // in seconds
                        'prefill': {
                          'contact': '7400724556',
                          'email': 'saudmirza871@example.com'
                        }
                      };
                      paymentgetController.razorpay.open(options);
                    }
                )
              ],
            ),
          ),
         )
    );
  }
}
