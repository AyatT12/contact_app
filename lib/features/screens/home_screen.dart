import 'dart:io';

import 'package:contact_app/core/utils/app_colors.dart';
import 'package:contact_app/core/utils/app_textstyles.dart';
import 'package:contact_app/core/utils/shared_pref.dart';
import 'package:contact_app/features/models/contact_model.dart';
import 'package:contact_app/features/widgets/add_button.dart';
import 'package:contact_app/features/widgets/add_contact_bottom_sheet.dart';
import 'package:contact_app/features/widgets/contact_card.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ContactModel> contacts = [];

  @override
  void initState() {
    super.initState();
    loadContacts();
  }

  Future<void> loadContacts() async {
    contacts = await SharedPref.getContacts();
    setState(() {});
  }

  Future<void> openBottomSheet() async {
    final bool? added = await showAddContactBottomSheet(context);

    if (added == true) {
      await loadContacts();
    }
  }

  Future<void> deleteContact(int index) async {
    await SharedPref.deleteContact(index);
    await loadContacts();
  }

  Future<void> deleteAllContacts() async {
    await SharedPref.deleteAllContacts();
    await loadContacts();
  }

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
            width: double.infinity,
            child: contacts.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Lottie.asset(
                        'assets/images/empty_list.json',
                        height: 250,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "There is No Contacts Added Here",
                        style: AppTextStyles.medium20,
                      ),
                    ],
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: contacts.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.67,
                        ),
                    itemBuilder: (context, index) {
                      final contact = contacts[index];
                      return ContactCard(
                        contact: contact,
                        onDelete: () => deleteContact(index),
                      );
                    },
                  ),
          ),
          Positioned(
            bottom: 30,
            right: 20,
            child: Column(
              spacing: 16,
              children: [
                if (contacts.isNotEmpty)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.red,
                      foregroundColor: AppColors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: deleteAllContacts,
                    child: Icon(Icons.delete, size: 25),
                  ),

                if (contacts.length < 6)
                  AddButton(
                    onPressed: openBottomSheet,
                    buttonTitle: const Icon(Icons.add, size: 25),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
