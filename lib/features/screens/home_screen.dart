import 'package:contact_app/core/utils/app_colors.dart';
import 'package:contact_app/core/utils/app_textstyles.dart';
import 'package:contact_app/features/widgets/add-button.dart';
import 'package:contact_app/features/widgets/add_contact_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        title: Image.asset(
          "assets/images/Logo.png",
          height: 40,
          fit: BoxFit.contain,
        ),
      ),
      body: Stack(
        children: [
          Container(
            color: AppColors.primaryColor,
            height: double.infinity,
            child: Column(
              children: [
                Lottie.asset('assets/images/empty_list.json'),
                const SizedBox(height: 16),
                Text(
                  "There is No Contacts Added Here",
                  style: AppTextStyles.medium20,
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 30,
            right: 20,
            child: AddButton(
              onPressed: () => showAddContactBottomSheet(context),
              buttonTitle: Icon(Icons.add, size: 25),
            ),
          ),
        ],
      ),
    );
  }
}
