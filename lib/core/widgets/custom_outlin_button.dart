import 'package:flutter/material.dart';
import 'package:nti_ecommerce/core/utils/app_colors.dart';

class CustomOutlineButton extends StatelessWidget {
  const CustomOutlineButton({super.key, this.onPressed, required this.text});
  final void Function()? onPressed;
  final String text;
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppColor.primary, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          minimumSize: Size(279, 55),
          backgroundColor: AppColor.white,
          foregroundColor: AppColor.primary,
          textStyle: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w600,
          ),
          shadowColor: Colors.transparent,
          padding: EdgeInsets.zero,
          alignment: Alignment.center,
        ),
        child: Text(text)
    );
  }
}
