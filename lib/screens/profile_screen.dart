import 'package:assaignment_6/hive.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vendor = Hive.box<Vendor>("vendorBox").get("vendor");

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: vendor == null
          ? const Center(child: Text("No Data"))
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Name: ${vendor.name}"),
                  Text("Email: ${vendor.email}"),
                  Text("Phone: ${vendor.phone}"),
                  Text("Username: ${vendor.username}"),
                ],
              ),
            ),
    );
  }
}

