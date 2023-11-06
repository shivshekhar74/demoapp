import 'dart:core';
import 'dart:ffi';
import 'package:flutter/material.dart';

// TODO:constant
const String versionConstant = '1.0';

// show dialog and update click => playstore

// TODO: colors
// const Color primaryColor = Color(0xFF2e3192);
const Color fadedPrimaryColor = Color(0xFFa2b7d8);
const Color secondaryColor = Color(0xFF00aff2);
const Color textColor = Color(0xFFFFFFFF);
const Color black_textColor = Color(0xFF212529);
const Color grey_textColor = Color(0xFFf2f2f2);
const Color grey_back = Color(0xFF3c3c3c);

const Color blue_textColor = Color(0xFF217bff);
const Color home_box_border_color = Color(0xFF0aa18a);
const Color button_background_color = Color(0xFF0bb092);
const Color button_text_color = Color(0xFFFFFFFF);
const Color green_box_backgound_color = Color(0xFF28a745);
const Color red_box_backgound_color = Color(0xFFdc3545);
const Color orange_box_backgound_color = Color(0xFFffc107);
const Color grey_box_backgound_color = Color(0xFFa7b0af);
const Color lighter_grey_container_backgound_color = Color(0xFFEFF3F4);
const Color light_grey_container_backgound_color = Color(0xFFF4F6F7);

const Color grey_color = Color(0xFF6c757d);
const Color light_grey_color = Color(0xFF9c9c9c);
const Color primaryColor = Color(0xFF01abef);
const Color red_box_color = Color(0xFFe73334);
const Color yellow_box_color = Color(0xFFfcc312);
const Color purple_box_color = Color(0xFF623cf1);
const Color green_box_color = Color(0xFF6bbe4c);
const Color pink_box_color = Color(0xFFd54e91);
const Color secodary_black = Color(0xFF3C3C3C);
const Color primary_black = Colors.black;


const intSharedPreference = "integer shared preferences";
const doubleSharedPreference = "double shared preferences";
const stringSharedPreference = "string shared preferences";
const mapSharedPreference = "map shared preferences";

const listSharedPreference = "list shared preferences";
const boolSharedPreference = "bool shared preferences";

//// ***API***///

const String baseUrl = 'https://reqres.in/api/';
const String usersEndpoint = 'users?page=2';

var lattidude = 0.00;
var longitude = 0.00;

var pickulattidude = 0.00;
var pickulongitude = 0.00;

var droplattidude = 0.00;
var droplongitude = 0.00;
String TotaldriveTime = "";

String drivernameShow = "";
String phoneshow = "";
String previous_booking_idshow = "";
String d_idshow = "";
String profile_imageShow = "";
