import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yahya_mobprog/constants.dart';
import 'package:yahya_mobprog/widgets/custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    this.filled = false,
    this.onPressed,
  });

  final String label;
  final bool filled;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final text = CustomText(
      text: label,
      fontSize: ScreenUtil().setSp(13),
      color: filled ? Colors.white : fbPrimary,
      fontWeight: FontWeight.bold,
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    );

    return SizedBox(
      height: ScreenUtil().setHeight(34),
      child: filled
          ? ElevatedButton(
              onPressed: onPressed ?? () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: fbPrimary,
                shape: shape,
              ),
              child: text,
            )
          : OutlinedButton(
              onPressed: onPressed ?? () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: fbPrimary),
                shape: shape,
              ),
              child: text,
            ),
    );
  }
}