import 'dart:convert';

import 'package:demoapp/Getx/api/ApiConstants.dart';
import 'package:demoapp/SharedPref.dart';
import 'package:demoapp/view/profile/userModel.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ProfileController extends GetxController {
  var items = [].obs;
  var isLoading = false.obs;
  UserModel? UserModelobj;
  var userid_;

  ///****Validation****//
  RxString fullName = "".obs;
  RxString emailID = "".obs,
      phoneNumber = "".obs,
      password = "".obs,
      confirmpassword = "".obs;

  void nextClick(String fullNameValue, emailIdvalue, phoneNumbervalue,
      passwordvalue, confirmpasswordvalue) {
    fullName.value = fullNameValue;
    emailID.value = emailIdvalue;
    phoneNumber.value = phoneNumbervalue;
    password.value = passwordvalue;
    confirmpassword.value = confirmpasswordvalue;

    if (fullNameValue == "") {
      validationAlert("Full Name cannot be blank");
      return;
    }

    if (emailIdvalue == "") {
      validationAlert("Email Name cannot be blank");
      return;
    }
    bool check = isEmail(emailIdvalue);
    if (!check) {
      validationAlert("Please enter valid email id");
      return;
    }

    if (phoneNumbervalue == "") {
      validationAlert("phone Number cannot be blank");
      return;
    }
    if (passwordvalue == "") {
      validationAlert("password cannot be blank");
      return;
    }
    if (confirmpasswordvalue == "") {
      validationAlert("confirm password cannot be blank");
      return;
    }
    if (passwordvalue != confirmpasswordvalue) {
      validationAlert("password mismatch");
      return;
    }
    registrationOfuser(fullNameValue, emailIdvalue, phoneNumbervalue,
        passwordvalue, confirmpasswordvalue);
    Get.showSnackbar(
      GetSnackBar(
        title: "User registered successfully ",
        message: "User ID ",
        duration: const Duration(seconds: 3),
      ),
    );
  }


  @override
  void onInit() {
    super.onInit();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> registrationOfuser(
    String full_name,
    String email,
    String phone,
    String password,
    String confirmpasswordvalue,
  ) async {
    try {
      isLoading(true);
      var jsonResponse;
      Map data = {
        "full_name": full_name,
        "email": email,
        "phone": phone,
        "password": password,
        "confirm_password": confirmpasswordvalue
      };
      var url = ApiConstants.Lexregister;
      String body = json.encode(data);
      var response = await http.post(Uri.parse(url),
          body: body, headers: {'Content-Type': 'application/json'});

      if (response.statusCode == 200) {
        jsonResponse = json.decode(response.body.toString());
        String jsonTutorial = jsonEncode(jsonResponse);
        var respo = jsonDecode(jsonTutorial);
        String status = respo['status'].toString();
        if (status == "404") {
          String error = respo['error'].toString();
          Get.showSnackbar(
            GetSnackBar(
              title: "ERROR",
              message: error,
              duration: Duration(seconds: 3),
            ),
          );
        } else {
          UserModelobj = UserModel.fromJson(jsonResponse);
          var uid = UserModelobj?.uid.toString();
          var message = UserModelobj?.message.toString();
          Get.showSnackbar(
            GetSnackBar(
              title: "User registered successfully ",
              message: "User ID -${uid!}",
              duration: const Duration(seconds: 3),
            ),
          );
          SharedPref.setcustmerid(int.parse(uid));
          Get.toNamed("/navmain", arguments: ['parameter1', 'parameter2']);
        }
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
  }

  Future<void> getuserdetails(
      String full_name,
      String email,
      String phone,
      String password,
      String confirmpasswordvalue,
      ) async {
    try {
      isLoading(true);
      var jsonResponse;
      Map data = {
        "full_name": full_name,
        "email": email,
        "phone": phone,
        "password": password,
        "confirm_password": confirmpasswordvalue
      };
      var url = ApiConstants.Lexregister;
      String body = json.encode(data);
      var response = await http.post(Uri.parse(url),
          body: body, headers: {'Content-Type': 'application/json'});

      if (response.statusCode == 200) {
        jsonResponse = json.decode(response.body.toString());

        UserModelobj = UserModel.fromJson(jsonResponse);
        var uid = UserModelobj?.uid.toString();
        var message = UserModelobj?.message.toString();
        Get.showSnackbar(
          GetSnackBar(
            title: "User registered successfully ",
            message: "User ID -${uid!}",
            duration: const Duration(seconds: 3),
          ),
        );
        SharedPref.setcustmerid(int.parse(uid));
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
  }

  fetchuserData(String id) async {
    try {
      isLoading(true);
      var url = ApiConstants.userDetails+id;
      http.Response response = await http.get(
          Uri.parse(url));
      if (response.statusCode == 200) {
        var result = jsonDecode(response.body.toString());
        Get.showSnackbar(
          GetSnackBar(
            title: "Error",
            message: result.toString(),
            duration: const Duration(seconds: 3),
          ),
        );
      } else {
        Get.showSnackbar(
          GetSnackBar(
            title: "Error",
            message: 'error fetching data',
            duration: const Duration(seconds: 3),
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

