import 'package:demoapp/Controller/HomeController.dart';
import 'package:demoapp/Controller/RidesController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants.dart';

class RidesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: primary_black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        iconTheme: const IconThemeData(
          color: primary_black,
        ),
        // the App.build method, and use it to set our appbar title.
        title: Text("My Rides",
          textAlign: TextAlign.left,
          style: const TextStyle(
            color: primary_black,
              fontFamily: "FontMain",
            fontWeight: FontWeight.bold
          ),
        ),
      ),
      body: Stack(
        children: [
          Container(
            height: size.height * 0.5,
            decoration: const BoxDecoration(
              color: yellow_box_color,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 50),
              child: Container(
                height: size.height * 0.6,
                width: size.width * 0.9,
                decoration: BoxDecoration(
                  color: secodary_black,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  // mainAxisAlignment: ,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    Container(
                      height: 65,
                      width: size.width * 0.8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: primary_black.withOpacity(0.5),
                          ),
                          const BoxShadow(
                            color: secodary_black,
                            spreadRadius: -2.0,
                            blurRadius: 2.0,
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Obx(() {
                          return Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Get.find<RidesController>().changeTile(0);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Get.find<RidesController>()
                                                      .selectedTile
                                                      .value ==
                                                  0
                                              ? yellow_box_color
                                                  .withOpacity(0.5)
                                              : Colors.transparent,
                                        ),
                                        BoxShadow(
                                          color: Get.find<RidesController>()
                                                      .selectedTile
                                                      .value ==
                                                  0
                                              ? yellow_box_color
                                              : Colors.transparent,
                                          spreadRadius: -2.0,
                                          blurRadius: 2.0,
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Active Rides",
                                        textAlign: TextAlign.left,
                                        style: TextStyle(
                                        fontFamily: "FontMain",
                                          color: Get.find<RidesController>()
                                                      .selectedTile
                                                      .value ==
                                                  0
                                              ? primary_black
                                              : grey_textColor,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Get.find<RidesController>().changeTile(1);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Get.find<RidesController>()
                                                      .selectedTile
                                                      .value ==
                                                  1
                                              ? yellow_box_color
                                                  .withOpacity(0.5)
                                              : Colors.transparent,
                                        ),
                                        BoxShadow(
                                          color: Get.find<RidesController>()
                                                      .selectedTile
                                                      .value ==
                                                  1
                                              ? yellow_box_color
                                              : Colors.transparent,
                                          spreadRadius: -2.0,
                                          blurRadius: 2.0,
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Past Rides",
                                        textAlign: TextAlign.left,
                                        style: TextStyle(
                          fontFamily: "FontMain",
                                          color: Get.find<RidesController>()
                                                      .selectedTile
                                                      .value ==
                                                  1
                                              ? primary_black
                                              : grey_textColor,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/images/no_rides.png",
                            height: 150,
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          const Text(
                            "No Active Rides Found",
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: "FontMain",
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
