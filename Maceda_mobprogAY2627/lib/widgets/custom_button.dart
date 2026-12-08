import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'elevated',
    required this.buttonName,
    this.fontColor = Colors.black,
    required this.onPressed,
    this.outlineColor = Colors.black,
    this.backgroundColor,
    this.icon,
    this.iconColor,
  });

  final String buttonType;
  final String buttonName;
  final Color fontColor;
  final VoidCallback onPressed;
  final Color outlineColor;
  final Color? backgroundColor;
  final IconData? icon;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final normalizedButtonType = buttonType.toLowerCase();
    final child = icon == null
        ? _buttonText
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: iconColor ?? fontColor),
              SizedBox(width: ScreenUtil().setWidth(5)),
              _buttonText,
            ],
          );
    final padding = EdgeInsets.symmetric(
      horizontal: ScreenUtil().setWidth(30),
      vertical: ScreenUtil().setHeight(10),
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    );

    if (normalizedButtonType == 'outlined') {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding,
          shape: shape,
          side: BorderSide(color: outlineColor),
          backgroundColor: backgroundColor,
        ),
        child: child,
      );
    }

    if (normalizedButtonType == 'text') {
      return TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: padding,
          shape: shape,
          backgroundColor: backgroundColor,
        ),
        child: child,
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: padding,
        shape: shape,
        backgroundColor: backgroundColor,
      ),
      child: child,
    );
  }

  Widget get _buttonText => CustomText(
    text: buttonName,
    fontSize: ScreenUtil().setSp(12),
    color: fontColor,
  );
}
