import 'dart:convert';

import 'package:demoapp/Getx/api/ApiConstants.dart';
import 'package:demoapp/SharedPref.dart';
import 'package:demoapp/view/profile/UserData.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class AccountViewController extends GetxController {
  var items = [].obs;
  var isLoading = false.obs;
  UserData? UserData_obj;
  var userid_;

  ///****Validation****//
  RxString fullName = "".obs;


  @override
  void onInit() {

    SharedPref.getcustmerid().then((value) {
      fetchuserData(value.toString());

    });

    super.onInit();
  }

  @override
  void dispose() {
    super.dispose();
  }

  fetchuserData(String id) async {
    try {
      isLoading(true);
      var url = ApiConstants.userDetails+id;
      http.Response response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        var result = jsonDecode(response.body.toString());
        UserData_obj = UserData.fromJson(result);
        print(result);
      } else {
        Get.showSnackbar(
          const GetSnackBar(
            title: "Error",
            message: 'error fetching data',
            duration: Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      GetSnackBar(
        title: "Error",
        message: 'Error while getting data is $e',
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading(false);
    }
    update();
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

bool isEmail(String em) {
  String p =
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
  RegExp regExp = new RegExp(p);
  return regExp.hasMatch(em);
}

