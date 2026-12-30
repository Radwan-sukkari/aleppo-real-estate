import 'package:flutter/material.dart';
import 'package:real_estate_v2/common/extensions/font_extensions.dart';

import 'app_image.dart';

enum ButtonContentType { text, icon, image }

enum ButtonStyle { withoutAnimation, animated, icon, text }

enum ImageType { assets, network }

class AppButton extends StatelessWidget {
  final Color? outlineColor;
  final Color? filledColor;
  final Color? contentColor;
  final String? title;
  final TextStyle? textStyle;
  final String? image;
  final double? radius;
  final double? height;
  final double? imageHeight;
  final double? imageWidth;
  final double? iconSize;
  final double? width;
  final EdgeInsetsGeometry? contentPadding;
  final List<BoxShadow>? shadow;
  final IconData? icon;
  final Function()? onTap;
  final Function()? onDoubleTap;

  final ButtonContentType? buttonType;
  final ButtonStyle buttonStyle;
  final ImageType? imageType;

  const AppButton.animated({
    super.key,
    this.outlineColor,
    this.filledColor,
    this.contentColor,
    this.title,
    this.textStyle,
    this.radius = 12,
    this.height,
    this.width,
    this.imageHeight = 25,
    this.imageWidth = 25,
    this.contentPadding,
    this.shadow,
    this.iconSize = 25,
    this.icon,
    this.image,
    this.imageType,
    this.onTap,
    this.onDoubleTap,
    required this.buttonType,
  }) : buttonStyle = ButtonStyle.animated;

  const AppButton.withoutAnimation({
    super.key,
    this.outlineColor,
    this.contentColor,
    this.title,
    this.textStyle,
    this.radius = 12,
    this.height,
    this.width,
    this.filledColor,
    this.imageHeight = 25,
    this.imageWidth = 25,
    this.contentPadding,
    this.shadow,
    this.iconSize = 25,
    this.icon,
    this.image,
    this.imageType,
    this.onTap,
    this.onDoubleTap,
    required this.buttonType,
  }) : buttonStyle = ButtonStyle.withoutAnimation;

  const AppButton.icon({
    super.key,
    required this.onTap,
    this.icon,
    this.iconSize,
    this.contentColor,
  }) : buttonStyle = ButtonStyle.icon,
        outlineColor = null,
        filledColor = null,
        title = null,
        textStyle = null,
        image = null,
        radius = null,
        height = null,
        imageHeight = null,
        imageWidth = null,
        width = null,
        contentPadding = null,
        shadow = null,
        onDoubleTap = null,
        buttonType = null,
        imageType = null;

  const AppButton.text({
    super.key,
    required this.onTap,
    this.title,
    this.textStyle,
  }) : buttonStyle = ButtonStyle.text,
        outlineColor = null,
        filledColor = null,
        contentColor = null,
        image = null,
        radius = null,
        height = null,
        imageHeight = null,
        imageWidth = null,
        iconSize = null,
        width = null,
        contentPadding = null,
        shadow = null,
        icon = null,
        onDoubleTap = null,
        buttonType = null,
        imageType = null;

  @override
  Widget build(BuildContext context) {
    return switch (buttonStyle) {
      ButtonStyle.withoutAnimation => GestureDetector(
          onDoubleTap: onDoubleTap,
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(radius!),
              border: Border.all(color: outlineColor ?? context.primaryColor),
              boxShadow: shadow,
              color: onTap == null && onDoubleTap == null ? Colors.grey : filledColor ?? context.primaryColor,
            ),
            padding: contentPadding,
            width: width ?? 200,
            height: height ?? 50,
            child: switch (buttonType!) {
              ButtonContentType.text => Center(
                  child: Text(
                    title!,
                    textAlign: TextAlign.center,
                    style: textStyle ?? context.theme.textTheme.headlineSmall,
                  ),
                ),
              ButtonContentType.icon => Icon(
                  icon,
                  color: contentColor ?? context.onPrimaryColor,
                  size: iconSize,
                ),
              ButtonContentType.image => switch (imageType!) {
                  ImageType.assets => AppImage.asset(
                      image!,
                      fit: BoxFit.cover,
                    ),
                  ImageType.network => AppImage.network(
                      image!,
                      fit: BoxFit.cover,
                    ),
                },
            },
          ),
        ),
      ButtonStyle.animated => InkWell(
          borderRadius: BorderRadius.circular(radius!),
          onDoubleTap: onDoubleTap,
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(radius!),
              border: Border.all(color: outlineColor ?? context.primaryColor),
              boxShadow: shadow,
              color: onTap == null && onDoubleTap == null ? Colors.grey : filledColor ?? context.primaryColor,
            ),
            padding: contentPadding,
            width: width ?? 200,
            height: height ?? 50,
            child: switch (buttonType!) {
              ButtonContentType.text => Center(
                  child: Text(
                    title!,
                    textAlign: TextAlign.center,
                    style: textStyle ?? context.theme.textTheme.headlineSmall,
                  ),
                ),
              ButtonContentType.icon => Icon(
                  icon,
                  color: contentColor ?? context.onPrimaryColor,
                  size: iconSize,
                ),
              ButtonContentType.image => switch (imageType!) {
                  ImageType.assets => AppImage.asset(
                      image!,
                      fit: BoxFit.cover,
                      width: imageWidth,
                      height: imageHeight,
                    ),
                  ImageType.network => AppImage.network(
                      image!,
                      fit: BoxFit.cover,
                      width: imageWidth,
                      height: imageHeight,
                    ),
                },
            },
          ),
        ),
      ButtonStyle.icon => IconButton(
          onPressed: onTap,
          icon: Icon(
            icon,
            color: onTap == null ? Colors.grey : contentColor ?? context.onPrimaryColor,
            size: iconSize,
          ),
        ),
      ButtonStyle.text => TextButton(
          onPressed: onTap,
          child: Text(
            title!,
            style: textStyle!,
          ),
        ),
    };
  }
}
