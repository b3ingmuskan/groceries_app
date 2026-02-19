import 'dart:io';
import 'package:flutter/material.dart';
import 'edit_profile_page.dart';

class MyDetailsPage extends StatefulWidget {
  const MyDetailsPage({super.key});

  @override
  State<MyDetailsPage> createState() => _MyDetailsPageState();
}

class _MyDetailsPageState extends State<MyDetailsPage> {
  String name = "User";
  String phone = "+91 XXXXX XXXXX";
  String email = "Add email";
  String gender = "Select gender";
  String address = "Add address";
  String? profileImage; // avatar image path (comes from edit page)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        title: const Text(
          "My Profile",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: Column(
          children: [
            // ================= PROFILE HEADER =================
            Row(
              children: [
                // 🔒 STATIC AVATAR (NOT CLICKABLE)
                CircleAvatar(
                  radius: 42,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: profileImage != null
                      ? FileImage(File(profileImage!))
                      : null,
                  child: profileImage == null
                      ? const Icon(Icons.person, size: 38)
                      : null,
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(phone, style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),

                // ✏️ EDIT ICON (ONLY WAY TO EDIT)
                IconButton(
                  icon: const Icon(Icons.edit, color: Color(0xFF00A884)),
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditProfilePage(
                          name: name,
                          email: email,
                          gender: gender,
                          phone: phone,
                          address: address,
                          profileImage: profileImage,
                        ),
                      ),
                    );

                    if (result != null) {
                      setState(() {
                        name = result["name"];
                        email = result["email"];
                        gender = result["gender"];
                        phone = result["phone"];
                        address = result["address"];
                        profileImage = result["profileImage"];
                      });
                    }
                  },
                ),
              ],
            ),

            const SizedBox(height: 32),

            // ================= DETAILS =================
            profileField("Email", email, Icons.email),
            const SizedBox(height: 16),

            profileField("Gender", gender, Icons.person_outline),
            const SizedBox(height: 16),

            profileField("Phone Number", phone, Icons.phone),
            const SizedBox(height: 16),

            profileField(
              "Address",
              address,
              Icons.location_on,
              maxLines: 3,
              height: 110,
            ),
          ],
        ),
      ),
    );
  }

  // ================= FIELD WIDGET =================
  Widget profileField(
    String label,
    String value,
    IconData icon, {
    int maxLines = 1,
    double height = 60,
  }) {
    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black87),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 24),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  maxLines: maxLines,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
