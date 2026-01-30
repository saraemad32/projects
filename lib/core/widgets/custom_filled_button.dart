import 'package:flutter/material.dart';
import 'package:nti_ecommerce/core/utils/app_colors.dart';

class CustomFilledButton extends StatelessWidget {
  const CustomFilledButton({super.key, this.onPressed, required this.text, this.width,});
  final void Function()? onPressed;
  final String text;
  final double? width;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: 55,
      child: ElevatedButton(onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColor.primary,
            foregroundColor: AppColor.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            textStyle: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w600,
            ),
            shadowColor: Colors.transparent,
            padding: EdgeInsets.zero,
            alignment: Alignment.center,
          ),
          child: Text(text)),
    );
  }
}
