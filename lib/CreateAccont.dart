import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:telechat/CustomButton.dart';
import 'package:telechat/CustonTextField.dart';
import 'package:telechat/LoginController.dart';
import 'package:telechat/appRout.dart';

class Createaccont extends StatefulWidget {
  const Createaccont({super.key});

  @override
  State<Createaccont> createState() => _CreateaccontState();
}

class _CreateaccontState extends State<Createaccont> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      builder: (controller) {
        return Scaffold(
          appBar:AppBar(
            centerTitle: true,
            title: Text("Sign Up",style:TextStyle(fontWeight:FontWeight.w500,fontSize:20.sp),),
            elevation:0,
            scrolledUnderElevation:0,
          ),
          body:SingleChildScrollView(
            scrollDirection:Axis.vertical,
            child: Padding(padding:EdgeInsets.symmetric(horizontal:25 ,vertical:25),
              child:Column(
               // mainAxisAlignment:MainAxisAlignment.center,
                crossAxisAlignment:CrossAxisAlignment.center,
                children: [
                  Obx(()=>       InkWell(
                onTap:(){
          controller.pickImage();
          },
            child: Container(
              height:100,
              width:100,
              decoration:BoxDecoration(
                  color:Colors.lightBlue,
                  shape:BoxShape.circle,
                  image:controller.selectedImage.value.path==""?null:DecorationImage(image:FileImage(controller.selectedImage.value),fit:BoxFit.cover)
              ),
              child:Center(
                child:Icon(Icons.add,color:Colors.white,size:50,),
              ),
            ),
          ),
                  ),
                  SizedBox(height:15.h),
                  CostomFromField(
                    hintText:" Enter your name",
                    labelText:"Name",
                    onChanged:(value){
                      controller.userModel.value.name=value;
                    },
                  ),
                  SizedBox(height:15.h),
                  CostomFromField(
                    hintText:" Enter your phone number",
                    labelText:"Phone Number",
                    onChanged:(value){
                      controller.userModel.value.phone=value;
                    },
                  ),
                  SizedBox(height:15.h),
                  CostomFromField(
                    hintText:"yyy-mm-dd",
                    labelText:"date of barth",
                    onChanged:(value){
                      controller.userModel.value.dateOfBirth=value;
                    },
                  ),
                  SizedBox(height:15.h),
                  CostomFromField(
                    hintText:" Enter your email address",
                    labelText:"Email Address",
                    onChanged:(value){
                      controller.userModel.value.email=value;
                    },
                  ),
                  SizedBox(height:15.h),
                  Obx(
                        ()=> CostomFromField(
                      hintText:" Enter your password",
                      labelText:"Password",
                          onChanged:(value){
                            controller.userModel.value.password=value;
                          },
                      isSecured:controller.isSecured.value,
                      suffixIcon:IconButton(onPressed:(){
                        controller.isSecured.value=!controller.isSecured.value;
                      }, icon:Icon(controller.isSecured.value==true?Icons.visibility:Icons.visibility_off),),
                    ),
                  ),
                  SizedBox(height:15.h),
                  CustomButton(
                    height:48.h,
                    width:double.maxFinite,
                    text:"Sign Up",
                    onTap:(){
                      Get.toNamed(AppRoute.home);
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      }
    );
  }
}
