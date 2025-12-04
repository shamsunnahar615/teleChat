import 'package:get/get.dart';
import 'package:telechat/LoginController.dart';



class DependencyInjection extends Bindings{
  @override
  void dependencies() {

    ///================ Auth Controller =================

     Get.lazyPut(() =>LoginController(), fenix: true);

  }
}