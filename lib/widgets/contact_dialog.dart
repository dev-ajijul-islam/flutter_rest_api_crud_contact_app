import 'package:flutter/material.dart';

import 'package:practice_project/controllers/contact_controller.dart';

class ContactDialog {
  final BuildContext context;
  final String? id;
  final bool isUpdate;
  final String? name;
  final String? phone;
  final VoidCallback onCreateOrUpdate;

  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  ContactDialog.show({
    required this.context,
    required this.isUpdate,
    this.phone,
    this.name,
    required this.onCreateOrUpdate,
    this.id,
  }) {
    nameController.text = isUpdate ? name! : "";
    phoneController.text = isUpdate ? phone! : "";

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isUpdate ? "Update Contact" : "Add Contact"),
          shape: RoundedRectangleBorder(),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Name",
                  hintText: "Enter contact name",
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Phone",
                  hintText: "Enter phone number",
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      style: TextButton.styleFrom(
                        shape: RoundedRectangleBorder(),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Cancel",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(),
                      ),
                      onPressed: () {
                        isUpdate
                            ? ContactController.updateContact(
                                onCreateOrUpdate: onCreateOrUpdate,
                                name: nameController.text,
                                context: context,
                                id: id!,
                                phone: phoneController.text,
                              )
                            : ContactController.craateContact(
                                name: nameController.text,
                                phone: phoneController.text,
                                context: context,
                                onCreateOrUpdate: onCreateOrUpdate,
                              );
                      },
                      child: Text("Save"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
