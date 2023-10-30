import 'dart:convert';

import 'package:demoapp/constants.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:web_socket_channel/web_socket_channel.dart';

class ConfirmTripStartController extends GetxController {
  //**
  String customer_name = "",phone="",email="",distance="";
  var items = [].obs;
  var isLoading = false.obs;
  var driverRequest;
  var channel;
  var jsonString;
  var jsonResponse;
  ///****Validation****//
  RxString password = "".obs;

  @override
  void onInit() {
    super.onInit();
    var data = Get.arguments['data'] ?? "";
    if(data!="") {
      customer_name = data['driver_details']["full_name"].toString();
      phone = data['driver_details']["phone"].toString();
      distance = data["distance"].toString();
      previous_booking_idshow = data["previous_booking_id"].toString();
      d_idshow = data["d_id"].toString();
      drivernameShow = customer_name;
      phoneshow = phone;
    }
  }

  @override
  void dispose() {
    super.dispose();
  }


}

void validationAlert(String mgs) {
  Get.showSnackbar(
    GetSnackBar(
      message: mgs,
      duration: const Duration(seconds: 3),
    ),
  );
  return;
}
