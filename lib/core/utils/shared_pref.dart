import 'dart:convert';

import 'package:contact_app/features/models/contact_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static const String key = "contacts";

  static Future<void> saveContact(ContactModel contact) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> contacts = prefs.getStringList(key) ?? [];

    contacts.add(jsonEncode(contact.toJson()));

    await prefs.setStringList(key, contacts);
  }

  static Future<List<ContactModel>> getContacts() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> contacts = prefs.getStringList(key) ?? [];

    return contacts.map((e) => ContactModel.fromJson(jsonDecode(e))).toList();
  }

  static Future<void> deleteContact(int index) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> contacts = prefs.getStringList(key) ?? [];

    contacts.removeAt(index);

    await prefs.setStringList(key, contacts);
  }

  static Future<void> deleteAllContacts() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }
}
