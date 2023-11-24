
import 'package:demoapp/Getx/api/NavigationService.dart';
import 'package:demoapp/drawer/Logout.dart';
import 'package:demoapp/drawer/helpandsupport.dart';
import 'package:demoapp/drawer/navmain.dart';
import 'package:demoapp/drawer/paymentmethord.dart';
import 'package:demoapp/drawer/promodcode.dart';
import 'package:demoapp/view/AddCard/AddCard.dart';
import 'package:demoapp/view/AppReports/TopicChoose.dart';
import 'package:demoapp/view/AppReports/appreport.dart';
import 'package:demoapp/view/Booking/ConfirmTripStart/CompleteTrip.dart';
import 'package:demoapp/view/Booking/ConfirmTripStart/ConfirmTripStart.dart';
import 'package:demoapp/view/ConfirmPickup/ConfirmPickup.dart';
import 'package:demoapp/view/ConfirmPickup/FindDriver.dart';
import 'package:demoapp/view/ContactUs/ContactUs.dart';
import 'package:demoapp/view/HomePage/HomeActivity.dart';
import 'package:demoapp/view/Loyalti/loyality.dart';
import 'package:demoapp/view/RateReview/RateAndReview.dart';
import 'package:demoapp/view/RidesPage/RidesPage.dart';
import 'package:demoapp/view/Setting/Setting.dart';
import 'package:demoapp/view/ShareApp/ShareApp.dart';
import 'package:demoapp/view/SplashScreen.dart';
import 'package:demoapp/view/TrackingPage/LiveTracking.dart';
import 'package:demoapp/view/TrackingPage/TrackingPage.dart';
import 'package:demoapp/view/bookForFuture/bookforfuture.dart';
import 'package:demoapp/view/profile/Account_view.dart';
import 'package:demoapp/view/profile/LoginPage.dart';
import 'package:demoapp/view/profile/WelcomeLogin/WelcomeLogin.dart';
import 'package:demoapp/view/profile/profile.dart';
import 'package:demoapp/view/profile/updateProfile/UpdateProfile.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'init.dart';
import 'view/RidesPage/bid_ride_page.dart';
import 'dart:io';

class MyHttpOverrides extends HttpOverrides{
  @override
  HttpClient createHttpClient(SecurityContext? context){
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port)=> true;
  }
}

void main() async {
  InitControllers().initialize();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  HttpOverrides.global = MyHttpOverrides();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp])
      .then((_) {
    runApp(const MyApp());
  });

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Lex Customer',
      debugShowCheckedModeBanner: false,
      navigatorKey: NavigationService.navigatorKey,
      //locale: Locale('en',"US"),
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      getPages: [
        GetPage(name: "/", page: () => SplashScreen()),
        GetPage(name: "/navmain", page: () => navmain()),
        GetPage(name: "/HomeActivity", page: () => HomeActivity()),
        GetPage(name: "/RidesPage", page: () => RidesPage()),
        GetPage(name: "/BidARidesPage", page: () => BidARidesPage()),
        GetPage(name: "/UpdateProfile", page: () => UpdateProfile()),
        GetPage(name: "/loyality", page: () => loyality()),
        GetPage(name: "/paymentmethord", page: () => paymentmethord()),
        GetPage(name: "/TrackingPage", page: () => TrackingPage()),
        GetPage(name: "/Setting", page: () => Setting()),
        GetPage(name: "/helpandsupport", page: () => helpandsupport()),
        GetPage(name: "/appreport", page: () => appreport()),
        GetPage(name: "/promodcode", page: () => promodcode()),
        GetPage(name: "/ShareApp", page: () => ShareApp()),
        GetPage(name: "/Logout", page: () => Logout()),
        GetPage(name: "/AddCard", page: () => AddCard()),
        GetPage(name: "/ConfirmPickup", page: () => ConfirmPickup()),
        GetPage(name: "/FindDriver", page: () => FindDriver()),
        GetPage(name: "/ContactUs", page: () => ContactUs()),
        GetPage(name: "/LiveTracking", page: () => LiveTracking()),
        GetPage(name: "/RateAndReview", page: () => RateAndReview()),
        GetPage(name: "/bookforfuture", page: () => bookforfuture()),
        GetPage(name: "/LoginPage", page: () => LoginPage()),
        GetPage(name: "/Account_view", page: () => Account_view()),
        GetPage(name: "/ConfirmTripStart", page: () => ConfirmTripStart()),
        GetPage(name: "/CompleteTrip", page: () => CompleteTrip()),
        GetPage(name: "/profile", page: () => profile()),
        GetPage(name: "/TopicChoose", page: () => TopicChoose()),
        GetPage(name: "/WelcomeLogin", page: () => WelcomeLogin()),
      ],
    );
  }
}
