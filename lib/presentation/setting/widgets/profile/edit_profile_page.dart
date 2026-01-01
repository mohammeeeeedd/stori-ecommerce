// EditProfilePage.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/l10n/app_localizations.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloudinary_public/cloudinary_public.dart';

class EditProfilePage extends StatefulWidget {
  final String name;
  final String email;
  final String phone;
  final String imageUrl;

  const EditProfilePage({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
    required this.imageUrl,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;

  File? pickedImage;
  final ImagePicker picker = ImagePicker();

  final cloudinary = CloudinaryPublic(
    'deowpgtwk',
    'flutter_unsigned',
    cache: false,
  );

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    emailController = TextEditingController(text: widget.email);
    phoneController = TextEditingController(text: widget.phone);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  Future<void> pickImage() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        pickedImage = File(image.path);
      });
    }
  }

  Future<String?> uploadToCloudinary(File file) async {
    try {
      final response = await cloudinary.uploadFile(
        CloudinaryFile.fromFile(
          file.path,
          resourceType: CloudinaryResourceType.Image,
        ),
      );
      return response.secureUrl;
    } catch (e) {
      print("Cloudinary upload error: $e");
      return null;
    }
  }

  void save() async {
    String? newImageUrl;
    if (pickedImage != null) {
      newImageUrl = await uploadToCloudinary(pickedImage!);
    }

    Navigator.pop(context, {
      "name": nameController.text,
      "email": emailController.text,
      "phone": phoneController.text,
      "imageUrl": newImageUrl,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text("Edit Profile"),
        centerTitle: true,
        toolbarHeight: 100, // زيادة الارتفاع "تخلي المحتوى ينزل"
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Stack(
              children: [
                ClipOval(
                  child: Container(
                    width: 120,
                    height: 120,
                    color: Colors.grey.shade300,
                    child: Image(
                      image:
                          pickedImage != null
                              ? FileImage(pickedImage!)
                              : (widget.imageUrl.isNotEmpty
                                  ? NetworkImage(widget.imageUrl)
                                  : const AssetImage("assets/images/master.PNG")
                                      as ImageProvider),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 6,
                  right: 6,
                  child: GestureDetector(
                    onTap: pickImage,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.25),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        size: 18,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          TextField(
            controller: nameController,
            decoration: InputDecoration(
              labelText:
                  AppLocalizations.of(
                    context,
                  )!.name, // لاحظ lowercase للمتغير لو متبعته
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: AppColors.secondBackground,
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: emailController,
            decoration: InputDecoration(
              labelText: "Email",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: AppColors.secondBackground,
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: phoneController,
            decoration: InputDecoration(
              labelText: "Phone",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: AppColors.secondBackground,
            ),
          ),
          const SizedBox(height: 30),
          SizedBox(
            height: 50,
            child: ElevatedButton(
              onPressed: save,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff1D182A),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                "Save Changes",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';

// class EditProfilePage extends StatefulWidget {
//   final String name;
//   final String email;
//   final String phone;
//   final String imageUrl;
//   final Function(String, String, String, String) onSave;

//   const EditProfilePage({
//     super.key,
//     required this.name,
//     required this.email,
//     required this.phone,
//     required this.imageUrl,
//     required this.onSave,
//   });

//   @override
//   State<EditProfilePage> createState() => _EditProfilePageState();
// }

// class _EditProfilePageState extends State<EditProfilePage> {
//   late TextEditingController nameController;
//   late TextEditingController emailController;
//   late TextEditingController phoneController;
//   File? pickedImage;

//   final ImagePicker picker = ImagePicker();

//   @override
//   void initState() {
//     super.initState();
//     nameController = TextEditingController(text: widget.name);
//     emailController = TextEditingController(text: widget.email);
//     phoneController = TextEditingController(text: widget.phone);
//   }

//   @override
//   void dispose() {
//     nameController.dispose();
//     emailController.dispose();
//     phoneController.dispose();
//     super.dispose();
//   }

//   Future<void> pickImage() async {
//     final XFile? image = await picker.pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       setState(() {
//         pickedImage = File(image.path);
//       });
//     }
//   }

//   void save() {
//     String imagePath =
//         pickedImage != null
//             ? pickedImage!.path
//             : widget.imageUrl; // لو مستخدم الصورة القديمة
//     widget.onSave(
//       nameController.text,
//       emailController.text,
//       phoneController.text,
//       imagePath,
//     );
//     Navigator.pop(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Edit Profile"),
//         backgroundColor: const Color(0xff1D182A),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: ListView(
//           children: [
//             GestureDetector(
//               onTap: pickImage,
//               child: CircleAvatar(
//                 radius: 50,
//                 backgroundImage:
//                     pickedImage != null
//                         ? FileImage(pickedImage!)
//                         : (widget.imageUrl.isNotEmpty
//                                 ? NetworkImage(widget.imageUrl)
//                                 : const AssetImage("assets/images/lcon.png"))
//                             as ImageProvider,
//               ),
//             ),
//             const SizedBox(height: 20),
//             TextField(
//               controller: nameController,
//               decoration: const InputDecoration(labelText: "Name"),
//             ),
//             const SizedBox(height: 15),
//             TextField(
//               controller: emailController,
//               decoration: const InputDecoration(labelText: "Email"),
//             ),
//             const SizedBox(height: 15),
//             TextField(
//               controller: phoneController,
//               decoration: const InputDecoration(labelText: "Phone"),
//             ),
//             const SizedBox(height: 30),
//             ElevatedButton(
//               onPressed: save,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xff1D182A),
//                 padding: const EdgeInsets.symmetric(vertical: 15),
//               ),
//               child: const Text("Save Changes"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
