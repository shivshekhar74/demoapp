import 'dart:convert';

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
  void ConfirmPickup() async {
    try {
      /* jsonString = {
        "request": "requestBookingAccepted",
        "data": {"prev_booking_id": prev_booking_id, "d_id" :d_id }
      };
      String convertedJsonStr = json.encode(jsonString);
      final wsUrl = Uri.parse('wss://ridewithlex.com:7070');
      channel = WebSocketChannel.connect(wsUrl);
      channel.sink.add(convertedJsonStr);
      channel.stream.listen((message) {
        // channel.sink.close(status.goingAway);
        jsonResponse = json.decode(message);
        var response = jsonResponse['response'];
        var data = jsonResponse['data'];
        if (response == "requestBookingAccepted_resp") {
          Get.toNamed("/ConfirmPickup", arguments: {
            'data': jsonResponse['data'],
          });


        }
      });
*/

    } catch (e) {
      GetSnackBar(
        title: "Error",
        message: 'Error while getting data is $e',
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading(false);
    }

  }

  @override
  void onInit() {
    super.onInit();
    var data = Get.arguments['data'] ?? "";
    if(data!="") {
      customer_name = data['customer_details']["full_name"].toString();
      phone = data['customer_details']["phone"].toString();
      distance = data["distance"].toString();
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
