import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:slider_button/slider_button.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as status;

class FindDriver extends StatefulWidget {
  @override
  _EventsPageState createState() => _EventsPageState();
}

class _EventsPageState extends State<FindDriver> {
  @override
  void initState() {
    super.initState();
    var jsonResponse;
    final wsUrl = Uri.parse('wss://ridewithlex.com:7070');
    var channel = WebSocketChannel.connect(wsUrl);
    channel.stream.listen((message) {
      // channel.sink.close(status.goingAway);
      print("result " + message);
      jsonResponse = json.decode(message);
      var response = jsonResponse['response'];
      var data = jsonResponse['data'];
      if (response == "requestBookingAccepted_resp") {
        Get.toNamed("/ConfirmTripStart", arguments: {
          'data': jsonResponse['data'],
        });
      }


      else if(response == "driverBidBookingRequest_resp"){
        var data = jsonResponse['data'];
        var bid_amount = data['bid_amount'].toString();
        Get.dialog(
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(
                      Radius.circular(20),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Material(
                      child: Column(
                        children: [
                          const SizedBox(height: 10),
                           const Text(
                            "Bid Request From Driver",
                            textAlign: TextAlign.center,
                              style: TextStyle(
                              color: Color(0xff222b38),
                        fontWeight: FontWeight.w500,
                        fontSize: 17),
                          ),
                          const SizedBox(height: 15),
                           Text(
                            "CHF "+bid_amount,
                            textAlign: TextAlign.center,
                          ),
                          const Text(
                            "Are you sure want to accept ",
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 20),
                          //Buttons
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  child: const Text(
                                    'NO',
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: const Size(0, 45),
                                    primary: Colors.amber,
                                    onPrimary: const Color(0xFFFFFFFF),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).pop();

                                  },
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: ElevatedButton(
                                  child: const Text(
                                    'YES',
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: const Size(0, 45),
                                    primary: Colors.amber,
                                    onPrimary: const Color(0xFFFFFFFF),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  onPressed: () {


                                   var jsonString = {
                                      "request": "driverBidBookingAccepted",
                                      "data": {"bid_id": bid_amount}
                                    };
                                    String convertedJsonStr = json.encode(jsonString);
                                    final wsUrl = Uri.parse('wss://ridewithlex.com:7070');
                                    channel = WebSocketChannel.connect(wsUrl);
                                    channel.sink.add(convertedJsonStr);
                                    channel.stream.listen((message) {
                                    });
                                   Navigator.of(context).pop();
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );

      }


    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        extendBodyBehindAppBar: true,
        body: Container(
          color: Color(0xff4a4a4a),
          child: Column(
            children: [
              Expanded(
                flex: 6,
                child: Container(
                  margin: EdgeInsets.only(top: 90),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/images/SearchDriver.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  height: 40,
                  child: Center(
                    child: SliderButton(
                      action: () {
                        ///Do something here
                        Navigator.of(context).pop();
                      },
                      label: const Text(
                        "Slide to cancel ",
                        style: TextStyle(
                            color: Color(0xff222b38),
                            fontWeight: FontWeight.w500,
                            fontSize: 17),
                      ),
                      icon: const Text(
                        "x",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ));
  }
}
