import 'dart:io';

import 'package:get/get.dart';
import 'package:telechat/Model.dart';
import 'package:image_picker/image_picker.dart';

class LoginController extends GetxController{
  RxBool isSecured = RxBool(true);

  var userModel = UserModel().obs;

  var selectedImage = File("").obs;

  pickImage()async{
    final pickImage=await ImagePicker().pickImage(source:ImageSource.gallery);
    if ( pickImage!=null){
      selectedImage.value=File(pickImage.path);
      update();
      userModel.value.profilePicture= selectedImage.value.path;
    }
  }
}