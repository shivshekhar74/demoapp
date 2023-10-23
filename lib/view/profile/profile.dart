import 'package:demoapp/constants.dart';
import 'package:demoapp/view/profile/ProfileController.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class profile extends StatefulWidget {
  const profile({Key? key}) : super(key: key);

  @override
  State<profile> createState() => _profileState();
}

class _profileState extends State<profile> {
  final cltFullName = TextEditingController();
  final cltEmailId = TextEditingController();
  final cltphoneNumber = TextEditingController();
  final cltpassword = TextEditingController();
  final cltconfirmpassword = TextEditingController();
  final ProfileController ProfileControllerobj = Get.put(ProfileController());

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
        title: const Text(
          "Create Account",
          textAlign: TextAlign.left,
          style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: "FontMain"),
        ),
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              height: size.height * 0.30,
              width: size.height * 0.9,
              decoration: const BoxDecoration(
                color: yellow_box_color,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
            ),
            Container(
              height: size.height * 0.62,
              width: size.height * 0.9,
              margin:
                  EdgeInsets.only(left: 20, right: 20, top: size.height * 0.25),
              decoration: const BoxDecoration(
                color: grey_back,
                borderRadius: BorderRadius.all(Radius.circular(30)),
              ),
              child: Container(
                margin: EdgeInsets.only(
                    top: size.height * 0.08, left: 20, right: 20),
                child: Column(
                  children: [
                    Text(
                      "Get on Board",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          fontFamily: "FontMain"),
                    ),
                    TextFormField(
                      keyboardType: TextInputType.text,
                      controller: cltFullName,
                      style: const TextStyle(
                          color: Colors.white),
                      decoration: InputDecoration(
                        border: new UnderlineInputBorder(),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                        labelStyle: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontFamily: "FontMain"),
                        labelText: 'Full Name',
                      ),
                    ),
                    TextFormField(
                      keyboardType: TextInputType.emailAddress,
                      controller: cltEmailId,
                      style: const TextStyle(
                          color: Colors.white),
                      decoration: InputDecoration(
                        border: new UnderlineInputBorder(),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                        labelStyle: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontFamily: "FontMain"),
                        labelText: 'Email',
                      ),
                    ),
                    TextFormField(
                      keyboardType: TextInputType.number,
                      controller: cltphoneNumber,
                      style: const TextStyle(
                          color: Colors.white),
                      decoration: InputDecoration(
                        border: new UnderlineInputBorder(),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                        labelStyle: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontFamily: "FontMain"),
                        labelText: 'Phone Number',
                      ),
                    ),
                    TextFormField(
                      keyboardType: TextInputType.visiblePassword,
                      controller: cltpassword,
                      style: const TextStyle(
                          color: Colors.white),
                      decoration: InputDecoration(
                        border: new UnderlineInputBorder(),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                        labelStyle: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontFamily: "FontMain"),
                        labelText: 'Password',
                      ),
                    ),
                    TextFormField(
                      keyboardType: TextInputType.visiblePassword,
                      controller: cltconfirmpassword,
                      style: const TextStyle(
                          color: Colors.white),
                      decoration: InputDecoration(
                        border: new UnderlineInputBorder(),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                        labelStyle: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontFamily: "FontMain"),
                        labelText: 'Confirm Password',
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                   /* Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          "Join us vai",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontFamily: "FontMain"),
                        ),
                        Image.asset(
                          'assets/images/fb.png',
                          height: 25,
                          width: 25,
                        ),
                        Image.asset(
                          'assets/images/insta.png',
                          height: 25,
                          width: 25,
                        ),
                        Image.asset(
                          'assets/images/twitter.png',
                          height: 25,
                          width: 25,
                        ),
                      ],
                    ),*/
                  ],
                ),
              ),
            ),
            Container(
              height: size.height * 0.20,
              width: size.height * 0.9,
              margin: EdgeInsets.only(top: size.height * 0.20),
              child: Column(
                children: [
                  SizedBox(
                    width: 80,
                    height: 80,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(80),
                      child: Image.network(
                        'https://oflutter.com/wp-content/uploads/2021/02/girl-profile.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 20,
              height: 20,
              margin: EdgeInsets.only(
                  left: size.height * 0.26, top: size.height * 0.28),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(80), color: Colors.white),
              child: const Icon(
                Icons.add,
                color: Colors.black87,
                size: 20,
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: size.height * 0.82),
              child: Align(
                alignment: Alignment.bottomCenter,

                child: MaterialButton(
                  color: yellow_box_color,
                  height: 45,
                  minWidth: size.width * 0.6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  onPressed: () {
                     String fullName=cltFullName.text.toString();
                     String emailId=cltEmailId.text.toString();
                     String phoneNumber=cltphoneNumber.text.toString();
                     String password=cltpassword.text.toString();
                     String confirmpassword=cltconfirmpassword.text.toString();

                     ProfileControllerobj.nextClick(fullName,emailId,phoneNumber,password,confirmpassword);

                  },
                  child: SizedBox(
                    width: size.width * 0.6,
                    child: const Row(
                      children: <Widget>[
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(left: 32.0),
                            child: Text(
                              "NEXT",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "FontMain"),
                            ),
                          ),
                        ),
                        Icon(
                          Icons.arrow_right_alt,
                          size: 32.0,
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
