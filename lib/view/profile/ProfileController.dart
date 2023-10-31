import 'dart:convert';

import 'package:demoapp/Getx/api/ApiConstants.dart';
import 'package:demoapp/SharedPref.dart';
import 'package:demoapp/view/profile/userModel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class ProfileController extends GetxController {
  var items = [].obs;
  var isLoading = false.obs;
  UserModel? UserModelobj;
  var userid_;
  RxString imgPick = "".obs;
  String title="";

  ///****Validation****//
  RxString fullName = "".obs;
  RxString emailID = "".obs,
      phoneNumber = "".obs,
      password = "".obs,
      confirmpassword = "".obs;

  void nextClick(BuildContext context,String fullNameValue, emailIdvalue, phoneNumbervalue,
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
    registrationOfuser(context,fullNameValue, emailIdvalue, phoneNumbervalue,
        passwordvalue, confirmpasswordvalue);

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
  BuildContext context,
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
          Navigator.of(context) .pushNamedAndRemoveUntil("/navmain", (route) => false);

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
    update();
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
    update();
  }


  //// Profile
  Future<void> galleryupload(String file, String title) async {
    try {
      isLoading(true);
      var url = ApiConstants.multipartdd;
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.fields.addAll({'title': '$title'});
      request.files.add(await http.MultipartFile.fromPath('maltipart_file', file));
      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        var result = await response.stream.bytesToString();
        validationAlert(result.toString());
      } else {
        validationAlert(response.reasonPhrase.toString());
      }
    } catch (e) {
      validationAlert(e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> cameraupload(String file, String title) async {
    try {
      isLoading(true);
      var url = ApiConstants.multipartdd;
      var request = http.MultipartRequest(
          'POST', Uri.parse(url));
      request.fields.addAll({'title': '$title'});
      request.files.add(await http.MultipartFile.fromPath('maltipart_file', file));
      http.StreamedResponse response = await request.send();
      if (response.statusCode == 200) {
        var result = await response.stream.bytesToString();
        print("resulr"+result);
        validationAlert(result);
      } else {
        validationAlert(response.reasonPhrase.toString());
      }
    } catch (e) {
      validationAlert(e.toString());
    } finally {
      isLoading(false);
    }
  }

  void alertShow(BuildContext context, String title) {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        // we set up a container inside which
        // Returning SizedBox instead of a Container
        return SizedBox(
          height: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                OutlinedButton(
                  child: Text("Camera"),
                  style: OutlinedButton.styleFrom(
                    primary: Colors.grey.shade800,
                    side: BorderSide(
                      color: Colors.black54,
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    getImageCamera(title);
                  },
                ),
                const SizedBox(
                  height: 10,
                ),
                OutlinedButton(
                  child: Text("Gallery"),
                  style: OutlinedButton.styleFrom(
                    primary: Colors.grey.shade800,
                    side: BorderSide(
                      color: Colors.black54,
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    getImageGallery(title);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future getImageCamera(String title) async {
    final ImagePicker pickedFile = ImagePicker();
    final img = await pickedFile.pickImage(source: ImageSource.camera);
    if (img != null) {
      imgPick.value = img.path;
      cameraupload(img.path, title);
    } else {
      imgPick.value = "no image";
    }
  }

  Future getImageGallery(String title) async {
    final ImagePicker pickedFile = ImagePicker();
    final img = await pickedFile.pickImage(source: ImageSource.gallery);
    if (img != null) {
      imgPick.value = img.path;
      galleryupload(img.path, title);
    } else {
      imgPick.value = "no image";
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

