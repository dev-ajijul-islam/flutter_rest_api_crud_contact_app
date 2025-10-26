import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:practice_project/models/contact_model.dart';
import 'package:practice_project/utls/url.dart';

class ContactController {
  static List<ContactModel> contacts = [];

  // get contacts
  static Future<void> getContacts() async {
    Uri url = Uri.parse(Url.readUrl);
    try {
      var response = await http.get(url);
      if (response.statusCode == 200) {
        var jsonBody = jsonDecode(response.body);
        print(jsonBody);
        contacts = (jsonBody as List)
            .map((d) => ContactModel.fromJson(d))
            .toList();
      }
    } catch (e) {
      print("Error while loading data $e");
    }
  }

  //create contact
  static Future<void> craateContact({
    required String name,
    required String phone,
    required context,
    required onCreateOrUpdate,
  }) async {
    Uri url = Uri.parse(Url.createUrl);
    ContactModel contact = ContactModel(name: name, phone: phone);
    try {
      var response = await http.post(
        url,
        body: jsonEncode(contact.toJson()),
        headers: {"Content-Type": "application/json"},
      );
      if (response.statusCode == 200) {
        var jsonBody = jsonDecode(response.body);
        print(jsonBody);
        Navigator.pop(context);
        onCreateOrUpdate();
      } else {
        print(response.statusCode);
        print(response.body);
      }
    } catch (e) {
      print("Failed while creating contact $e");
    }
  }

  //update contact
  static Future<void> updateContact({
    required String id,
    required String name,
    required String phone,
    required context,
    required onCreateOrUpdate,
  }) async {
    Uri url = Uri.parse("${Url.updateUrl}/$id");
    try {
      var response = await http.patch(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"name": name, "phone": phone}),
      );
      if (response.statusCode == 200) {
        var jsonBody = jsonDecode(response.body);
        print(jsonBody);
        Navigator.pop(context);
        onCreateOrUpdate();
      } else {
        print(response.statusCode);
      }
    } catch (e) {
      print("Error while updating $e");
    }
  }

  // delete contacts
  static Future<void> deleteContact(String id) async {
    Uri url = Uri.parse("${Url.deleteUrl}/$id");
    try {
      var response = await http.delete(url);
      if (response.statusCode == 200) {
        var jsonBody = jsonDecode(response.body);
        print(jsonBody);
      } else {
        print(response.statusCode);
        print(response.body);
      }
    } catch (e) {
      print("Failed when deleting");
    }
  }
}
