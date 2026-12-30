import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';
import '../../../../common/const/app_consts.dart';
import '../../../../common/util/helpers/shared_preferences_helper.dart';
import '../../../../common/widgets/app_dialoge.dart';
import '../../../../core/di/injection.dart';
import '../../../home_page/presentation/widgets/app_snack_bar.dart';
import '../manager/saved_estates_bloc.dart';

class AddDeleteFromSaveHomeCard extends StatefulWidget {
  final bool isSaved;
  final int id;
  final bool isGo;

  const AddDeleteFromSaveHomeCard({super.key, required this.isSaved, required this.id, required this.isGo});

  @override
  State<AddDeleteFromSaveHomeCard> createState() => _AddDeleteFromSaveHomeCardState();
}

class _AddDeleteFromSaveHomeCardState extends State<AddDeleteFromSaveHomeCard> {
  late bool isSavedLocal;

  @override
  void initState() {
    super.initState();
    isSavedLocal = widget.isSaved;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<SavedEstatesBloc>(),
      child: BlocBuilder<SavedEstatesBloc, SavedEstatesState>(
        builder: (context, state) {
          return Center(
            child: GestureDetector(
              onTap: () async {
                final token = SharedPreferencesHelper.getData<String>(key: AppKeys.token);

                if (token == null) {
                  // Show dialog if token is null
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return const AppDialog();
                    },
                  );
                } else {
                  // Show snackbar
                  ScaffoldMessenger.of(context).showSnackBar(
                    AppSnackBar(
                      content: 'برجى الانتظار لثواني',
                      duration: 1000,
                      isIndicator: true,
                    ),
                  );

                  // Perform save/unsave logic
                  if (!isSavedLocal) {
                    setState(() {
                      isSavedLocal = true;
                    });
                    BlocProvider.of<SavedEstatesBloc>(context).add(
                      AddEstateToSavedEvent(
                        id: widget.id,
                        onSuccess: () {
                          setState(() {
                            isSavedLocal = true;
                          });
                        },
                      ),
                    );
                  } else {
                    setState(() {
                      isSavedLocal = false;
                    });
                    BlocProvider.of<SavedEstatesBloc>(context).add(
                      DeleteSavesEstatesEvent(
                        id: widget.id,
                        onSuccess: () {
                          setState(() {
                            isSavedLocal = false;
                          });
                        },
                      ),
                    );
                  }
                }
              },
              child: Icon(
                PhosphorIcons.bookmarkSimple(
                  isSavedLocal ? PhosphorIconsStyle.fill : PhosphorIconsStyle.bold,
                ),
                color: context.colorScheme.primary,
                size: 17,
              ),
            ),
          );
        },
      ),
    );
  }
}
