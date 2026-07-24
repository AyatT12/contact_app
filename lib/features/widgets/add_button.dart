import 'package:contact_app/core/utils/app_colors.dart';
import 'package:contact_app/core/utils/app_textstyles.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AddButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget buttonTitle;
  const AddButton({
    super.key,
    required this.onPressed,
    required this.buttonTitle,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.secondaryColor,
        foregroundColor: AppColors.primaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: onPressed,
      child: buttonTitle,
    );
  }
}
