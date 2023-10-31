import 'dart:convert';

import 'package:demoapp/Getx/api/ApiConstants.dart';
import 'package:demoapp/SharedPref.dart';
import 'package:demoapp/view/profile/UserData.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class AccountViewController extends GetxController {
  var items = [].obs;
  var isLoading = false.obs;
  UserData? UserData_obj;
  var userid_;
  RxString imgPick = "".obs;
  String title="";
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

