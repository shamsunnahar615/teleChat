import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  void Function()? onTap;
  String?text;
  double? height;
  double? width;

   CustomButton({super.key,this.text,this.height,this.width,this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onTap ,
      child: Container(
        padding:EdgeInsets.symmetric(horizontal:25,vertical:4),
        alignment:Alignment.center,
        height:height,
        width:width,
        decoration:BoxDecoration(
          color:Colors.lightBlue,
          borderRadius:BorderRadius.circular(8.r)
        ),
        child:Text(text??"",style:TextStyle(color:Colors.white,fontWeight:FontWeight.w500,fontSize:18),),
      ),
    );
  }
}
