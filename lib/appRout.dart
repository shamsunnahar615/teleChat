import 'package:get/get.dart';
import 'package:telechat/CreateAccont.dart';
import 'package:telechat/Home.dart';
import 'package:telechat/SpleshScreen.dart';
import 'package:telechat/login.dart';


class AppRoute{

  static const String login = "/login";
  static const String spleshScreen = "/spleshScreen";
  static const String home = "/home";
  static const String createAccount = "/createAccount";






  static List<GetPage>routes=[
    GetPage(name: login, page: () => Login()),
    GetPage(name: spleshScreen, page: () => SpleshScreen()),
    GetPage(name: home, page: () => Home()),
    GetPage(name: createAccount, page: () => Createaccont()),

  ];
}