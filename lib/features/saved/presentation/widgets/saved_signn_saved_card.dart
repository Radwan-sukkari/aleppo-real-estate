import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import 'package:real_estate_v2/common/extensions/navigator_extensions.dart';

import '../../../../core/di/injection.dart';
import '../../../home_page/presentation/widgets/app_snack_bar.dart';
import '../manager/saved_estates_bloc.dart';
import '../pages/saved_page.dart';

class SavedSignSavedCard extends StatelessWidget {
  final int id;
final bool isGo;
  SavedSignSavedCard({super.key, required this.id, required this.isGo});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<SavedEstatesBloc>(),
      child: BlocBuilder<SavedEstatesBloc, SavedEstatesState>(
        builder: (context, state) {
          return GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                  AppSnackBar(content: 'برجى الانتظار لثواني', duration:1000, isIndicator: true,)
              );
              BlocProvider.of<SavedEstatesBloc>(context)
                  .add(DeleteSavesEstatesEvent(
                      id: id,
                      onSuccess: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                            AppSnackBar(content: ' تم الالغاء من المحفوظات', duration: 600, isIndicator: false,)
                        );
                      isGo==true?  context.pushAndReplace(context, SavedPage()):SizedBox();
                      }));
            },
            child: Container(
              height: 30.h,
              width: 30.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(35).r,
                border:
                    Border.all(width: 0.4, color: context.colorScheme.primary),
              ),
              child: Center(
                child: Icon(
                  PhosphorIcons.bookmarkSimple(PhosphorIconsStyle.fill),
                  color: context.colorScheme.primary,
                  size: 20,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
