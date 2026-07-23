import 'package:contact_app/core/utils/app_colors.dart';
import 'package:contact_app/core/utils/app_textstyles.dart';
import 'package:contact_app/features/widgets/add-button.dart';
import 'package:contact_app/features/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

void showAddContactBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.primaryColor,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(40),
        topRight: Radius.circular(40),
      ),
    ),
    builder: (BuildContext context) {
      return Padding(
        padding: EdgeInsets.only(
          top: 20,
          left: 20,
          right: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 16,
            children: [
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.secondaryColor,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: SizedBox(
                      height: 150,
                      child: Lottie.asset('assets/images/image_picker.json'),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("User Name", style: AppTextStyles.medium16),
                        Divider(color: AppColors.secondaryColor, thickness: 1),
                        Text(
                          "example@email.com",
                          style: AppTextStyles.medium16,
                        ),
                        Divider(color: AppColors.secondaryColor, thickness: 1),
                        Text("+200000000000", style: AppTextStyles.medium16),
                        Divider(color: AppColors.secondaryColor, thickness: 1),
                      ],
                    ),
                  ),
                ],
              ),
              CustomTextField(hintText: "Enter User Name "),
              CustomTextField(hintText: "Enter User Email "),
              CustomTextField(hintText: "Enter User Phone "),
              SizedBox(
                width: double.infinity,
                child: AddButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  buttonTitle: Text("Enter User"),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
