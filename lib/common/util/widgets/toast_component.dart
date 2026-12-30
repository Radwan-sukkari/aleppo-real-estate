import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

class ToastComponent{
  static showToast(BuildContext context, {
    required String msg,
    Color? backgroundColor,
    Color? textColor,
  }){
    Fluttertoast.showToast(
        msg: msg,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: backgroundColor ?? context.primaryColor,
        textColor: textColor ?? context.onPrimaryColor,
        fontSize: 14.sp,
    );
  }
}