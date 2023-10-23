
import 'dart:convert';

import 'package:demoapp/Getx/api/ApiConstants.dart';
import 'package:demoapp/view/Setting/SettingModel.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

class TrackingController extends GetxController implements GetxService {
  var items = [].obs;
  var isLoading = false.obs;
  late SettingModel openseaModel;

  @override
  void onInit() {
    fetchData();
    super.onInit();
  }

  @override
  void dispose() {
    super.dispose();
  }

  fetchData() async {
    try {
      isLoading(true);
      http.Response response = await http.get(Uri.tryParse(
          ApiConstants.baseUrl + ApiConstants.usersEndpoint)!);
      if (response.statusCode == 200) {
        ///data successfully
        var result = jsonDecode(response.body.toString());
        openseaModel = SettingModel.fromJson(result);
        var  size= openseaModel.data.length;

        for (var i = 0; i < size; i++) {
          items.add(openseaModel.data[i].firstName);
        }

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

