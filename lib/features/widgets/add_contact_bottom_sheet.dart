import 'dart:io';
import 'package:contact_app/core/utils/app_colors.dart';
import 'package:contact_app/core/utils/app_textstyles.dart';
import 'package:contact_app/core/utils/shared_pref.dart';
import 'package:contact_app/features/models/contact_model.dart';
import 'package:contact_app/features/widgets/add_button.dart';
import 'package:contact_app/features/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

Future<bool?> showAddContactBottomSheet(BuildContext context) {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  String? selectedImagePath;
  final ImagePicker picker = ImagePicker();

  return showModalBottomSheet<bool>(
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
      return StatefulBuilder(
        builder: (BuildContext context, StateSetter setSheetState) {
          void updateText() => setSheetState(() {});

          nameController.addListener(updateText);
          emailController.addListener(updateText);
          phoneController.addListener(updateText);

          Future<void> pickImage() async {
            final XFile? image = await picker.pickImage(
              source: ImageSource.gallery,
            );
            if (image != null) {
              setSheetState(() {
                selectedImagePath = image.path;
              });
            }
          }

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
                      GestureDetector(
                        onTap: pickImage,
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.secondaryColor,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(28),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(26),
                            child: SizedBox(
                              height: 150,
                              width: 150,
                              child: selectedImagePath == null
                                  ? Lottie.asset(
                                      'assets/images/image_picker.json',
                                    )
                                  : Image.file(
                                      File(selectedImagePath!),
                                      fit: BoxFit.cover,
                                    ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              nameController.text.isEmpty
                                  ? "User Name"
                                  : nameController.text,
                              style: AppTextStyles.medium16,
                            ),
                            Divider(
                              color: AppColors.secondaryColor,
                              thickness: 1,
                            ),
                            Text(
                              emailController.text.isEmpty
                                  ? "example@email.com"
                                  : emailController.text,
                              style: AppTextStyles.medium16,
                            ),
                            Divider(
                              color: AppColors.secondaryColor,
                              thickness: 1,
                            ),
                            Text(
                              phoneController.text.isEmpty
                                  ? "+200000000000"
                                  : phoneController.text,
                              style: AppTextStyles.medium16,
                            ),
                            Divider(
                              color: AppColors.secondaryColor,
                              thickness: 1,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  CustomTextField(
                    hintText: "Enter User Name ",
                    controller: nameController,
                  ),
                  CustomTextField(
                    hintText: "Enter User Email ",
                    keyboardType: TextInputType.emailAddress,
                    controller: emailController,
                  ),
                  CustomTextField(
                    hintText: "Enter User Phone ",
                    keyboardType: TextInputType.phone,
                    controller: phoneController,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: AddButton(
                      onPressed: () async {
                        if (selectedImagePath == null) return;

                        ContactModel contact = ContactModel(
                          name: nameController.text,
                          email: emailController.text,
                          phone: phoneController.text,
                          imagePath: selectedImagePath!,
                        );

                        await SharedPref.saveContact(contact);

                        Navigator.pop(context, true);
                      },
                      buttonTitle: Text(
                        "Enter User",
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
