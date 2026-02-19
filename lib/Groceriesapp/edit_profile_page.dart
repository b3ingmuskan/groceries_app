import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class EditProfilePage extends StatefulWidget {
  final String name;
  final String email;
  final String gender;
  final String phone;
  final String address;
  final String? profileImage;

  const EditProfilePage({
    super.key,
    required this.name,
    required this.email,
    required this.gender,
    required this.phone,
    required this.address,
    this.profileImage,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final ImagePicker picker = ImagePicker();

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController addressController;

  String selectedGender = "";
  String? selectedImagePath;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    emailController = TextEditingController(text: widget.email);
    phoneController = TextEditingController(text: widget.phone);
    addressController = TextEditingController(text: widget.address);
    selectedGender = widget.gender;
    selectedImagePath = widget.profileImage;
  }

  // ================= AVATAR BOTTOM SHEET =================
  void showImagePickerSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              Container(
                height: 4,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 16),

              ListTile(
                leading: const Icon(Icons.camera_alt, size: 26),
                title: const Text(
                  "Take Photo",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                onTap: () async {
                  Navigator.pop(context);
                  final image = await picker.pickImage(
                    source: ImageSource.camera,
                  );
                  if (image != null) {
                    setState(() => selectedImagePath = image.path);
                  }
                },
              ),

              ListTile(
                leading: const Icon(Icons.photo, size: 26),
                title: const Text(
                  "Choose from Gallery",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                onTap: () async {
                  Navigator.pop(context);
                  final image = await picker.pickImage(
                    source: ImageSource.gallery,
                  );
                  if (image != null) {
                    setState(() => selectedImagePath = image.path);
                  }
                },
              ),

              if (selectedImagePath != null)
                ListTile(
                  leading: const Icon(
                    Icons.delete,
                    color: Colors.red,
                    size: 26,
                  ),
                  title: const Text(
                    "Remove Photo",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.red,
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    setState(() => selectedImagePath = null);
                  },
                ),

              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  // ================= GENDER BOTTOM SHEET =================
  void showGenderSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            const Text(
              "Select Gender",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            genderTile("Male"),
            genderTile("Female"),
            genderTile("Other"),

            const SizedBox(height: 12),
          ],
        );
      },
    );
  }

  Widget genderTile(String value) {
    return ListTile(
      leading: Icon(
        selectedGender == value
            ? Icons.radio_button_checked
            : Icons.radio_button_off,
        color: const Color(0xFF00A884),
      ),
      title: Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      onTap: () {
        setState(() => selectedGender = value);
        Navigator.pop(context);
      },
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        title: const Text(
          "Edit Profile",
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
            // 🔥 AVATAR
            InkWell(
              borderRadius: BorderRadius.circular(60),
              onTap: showImagePickerSheet,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: CircleAvatar(
                  key: ValueKey(selectedImagePath),
                  radius: 45,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: selectedImagePath != null
                      ? FileImage(File(selectedImagePath!))
                      : null,
                  child: selectedImagePath == null
                      ? const Icon(Icons.person, size: 42)
                      : null,
                ),
              ),
            ),

            const SizedBox(height: 32),

            profileInput(Icons.person, "Name", nameController),
            const SizedBox(height: 16),

            profileInput(Icons.email, "Email", emailController),
            const SizedBox(height: 16),

            profileInput(Icons.phone, "Phone Number", phoneController),
            const SizedBox(height: 16),

            // 🔥 GENDER FIELD (BOTTOM SHEET)
            GestureDetector(
              onTap: showGenderSheet,
              child: profileValueField(
                Icons.person_outline,
                "Gender",
                selectedGender.isEmpty ? "Select gender" : selectedGender,
              ),
            ),

            const SizedBox(height: 16),

            profileInput(
              Icons.location_on,
              "Address",
              addressController,
              maxLines: 3,
              height: 110,
            ),

            const SizedBox(height: 22),

            // 🔥 SAVE
            SizedBox(
              width: double.infinity,
              height: 65,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00A884),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context, {
                    "name": nameController.text,
                    "email": emailController.text,
                    "gender": selectedGender,
                    "phone": phoneController.text,
                    "address": addressController.text,
                    "profileImage": selectedImagePath,
                  });
                },
                child: const Text("Save", style: TextStyle(fontSize: 22)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= BORDER INPUT WITH ICON =================
  Widget profileInput(
    IconData icon,
    String label,
    TextEditingController controller, {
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
        children: [
          Icon(icon, size: 24, color: Colors.black),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              maxLines: maxLines,
              decoration: InputDecoration(
                border: InputBorder.none,
                labelText: label,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= READ-ONLY FIELD =================
  Widget profileValueField(IconData icon, String label, String value) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black87),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 24, color: Colors.black),
          const SizedBox(width: 12),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
