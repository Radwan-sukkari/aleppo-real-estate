import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../common/util/widgets/app_image.dart';
import '../../../../common/util/widgets/app_text.dart';
import '../../../../generated/assets.dart';
import '../../../home_page/data/models/get_contact_info.dart';

class ConnectionDetails extends StatelessWidget {
  ConnectionDetails({super.key, required this.data});

  final GetContactInfo data;

  final List<String> icons = [
    Assets.imagesTelegram,
    Assets.imagesWhatsapp,
    Assets.imagesPhone,
  ];

  final List<String> titles = [
    Assets.imagesTelegram,
    Assets.imagesWhatsapp,
    Assets.imagesPhone,
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 30.w, vertical: 20.h),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            data.telegramLink == null
                ? const SizedBox.shrink()
                : GestureDetector(
                    onTap: () {
                      launchUrl(Uri.parse(data.telegramLink!));
                    },
                    child: Row(
                      children: [
                        AppImage.asset(icons[0]),
                        10.horizontalSpace,
                        AppText.bodyLarge(
                          'تواصل معنا عبر التليغرام',
                          color: context.onPrimaryColor,
                        ),
                      ],
                    ),
                  ),
            11.verticalSpace,
            data.whatsappLink == null
                ? const SizedBox.shrink()
                : GestureDetector(
                    onTap: () {
                      launchUrl(Uri.parse(data.whatsappLink!));
                    },
                    child: Row(
                      children: [
                        AppImage.asset(icons[1]),
                        10.horizontalSpace,
                        AppText.bodyLarge(
                          'تواصل معنا عبر الواتس اب',
                          color: context.onPrimaryColor,
                        ),
                      ],
                    ),
                  ),
            11.verticalSpace,
            data.phone == null
                ? const SizedBox.shrink()
                : GestureDetector(
                    onTap: () async {
                      final Uri call = Uri(
                        scheme: 'tel',
                        path: data.phone!,
                      );
                      if(await canLaunchUrl(call)){
                        await launchUrl(call);
                      }else{
                        Fluttertoast.showToast(
                          msg: 'There are an error while call\n ${data.phone}',
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.CENTER,
                          timeInSecForIosWeb: 1,
                          backgroundColor: Colors.red,
                          textColor: Colors.white,
                          fontSize: 14,
                        );
                      }
                    },
                    child: Row(
                      children: [
                        AppImage.asset(icons[2]),
                        10.horizontalSpace,
                        AppText.bodyLarge(
                          'تواصل معنا عبر الرقم',
                          color: context.onPrimaryColor,
                        ),
                      ],
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
