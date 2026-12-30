import 'package:flutter/widgets.dart';

/// The icons the app uses from the Phosphor font.
///
/// The package extends [IconData], which is a final class in current Flutter,
/// so its Dart code no longer compiles. The font still works, and it is all that
/// is needed here.
abstract final class AppIcons {
  static const bookmark = IconData(0xe0ea,
      fontFamily: 'PhosphorRegular', fontPackage: 'phosphor_flutter', matchTextDirection: true);
  static const bookmarkBold = IconData(0xe0ea,
      fontFamily: 'PhosphorBold', fontPackage: 'phosphor_flutter', matchTextDirection: true);
  static const bookmarkFill = IconData(0xe0ea,
      fontFamily: 'PhosphorFill', fontPackage: 'phosphor_flutter', matchTextDirection: true);
  static const search = IconData(0xe30c,
      fontFamily: 'PhosphorRegular', fontPackage: 'phosphor_flutter', matchTextDirection: true);
}
