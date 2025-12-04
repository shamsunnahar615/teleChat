import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:telechat/CustomButton.dart';
import 'package:telechat/CustonTextField.dart';
import 'package:telechat/LoginController.dart';
import 'package:telechat/appRout.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      builder: (controller) {
        return Scaffold(
          body:Padding(padding:EdgeInsets.symmetric(horizontal:25 ,vertical:25),
          child:SingleChildScrollView(
            scrollDirection:Axis.vertical,
            child: Center(
              child: Column(
                mainAxisAlignment:MainAxisAlignment.center,
                crossAxisAlignment:CrossAxisAlignment.center,
                  children: [
                   Image(image:NetworkImage("https://upload.wikimedia.org/wikipedia/commons/thumb/8/83/Telegram_2019_Logo.svg/1200px-Telegram_2019_Logo.svg.png"),width:60.w,),
                    SizedBox(height:10.h),
                    Text("Sign in",style:TextStyle(fontWeight:FontWeight.w500,fontSize:20.sp),),
                    Text("Please enter your details to continue with your account ",textAlign:TextAlign.center,style:TextStyle(fontSize:12.sp,color:Colors.black54),),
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
                     text:"Login",
                     onTap:(){
                       Get.toNamed(AppRoute.home);
                     },
                   ),
                    SizedBox(height:10.h),
                    TextButton(onPressed:(){
                      Get.toNamed(AppRoute.createAccount);
                    }, child:Text("CREATE a NEW ACCOUNT",style:TextStyle(fontSize:12.sp,fontWeight:FontWeight.w500),))
                  ],
              ),
            ),
          ),
          ),
        );
      }
    );
  }
}
