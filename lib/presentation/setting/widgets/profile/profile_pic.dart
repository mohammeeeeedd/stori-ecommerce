// ProfilePicSetting.dart
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/presentation/setting/widgets/profile/edit_profile_page.dart';

class ProfilePicSetting extends StatelessWidget {
  final String name;
  final String email;
  final String phone;
  final String imageUrl;
  final Function(String, String, String, String?) onEdit;

  const ProfilePicSetting({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
    required this.imageUrl,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          CircleAvatar(
            key: ValueKey(imageUrl),
            radius: 50,
            backgroundImage:
                imageUrl.isNotEmpty
                    ? NetworkImage(imageUrl)
                    : const AssetImage("assets/images/master.PNG")
                        as ImageProvider,
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (_) => EditProfilePage(
                            name: name,
                            email: email,
                            phone: phone,
                            imageUrl: imageUrl,
                          ),
                    ),
                  );

                  if (result != null) {
                    onEdit(
                      result["name"],
                      result["email"],
                      result["phone"],
                      result["imageUrl"],
                    );
                  }
                },
                child: const Icon(Icons.edit, size: 20, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(email, style: const TextStyle(fontSize: 16, color: Colors.grey)),
        ],
      ),
    );
  }
}





// class ProfilePicSetting extends StatefulWidget {
//   final String name;
//   final String email;
//   final String phone;
//   final String imageUrl;
//   final File? pickedImage; // ← أضف هذا
//   final Function(String, String, String, String, File?)
//   onEdit; // ← أضف الـ File

//   const ProfilePicSetting({
//     super.key,
//     required this.name,
//     required this.email,
//     required this.phone,
//     required this.imageUrl,
//     this.pickedImage,
//     required this.onEdit,
//   });

//   @override
//   State<ProfilePicSetting> createState() => _ProfilePicSettingState();
// }

// class _ProfilePicSettingState extends State<ProfilePicSetting> {
//   File? localPickedImage;

//   Future pickImage() async {
//     final picker = ImagePicker();
//     final file = await picker.pickImage(source: ImageSource.gallery);
//     if (file != null) {
//       setState(() => localPickedImage = File(file.path));
//       // نرسل البيانات للصفحة الرئيسية
//       widget.onEdit(
//         widget.name,
//         widget.email,
//         widget.phone,
//         widget.imageUrl,
//         File(file.path),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     ImageProvider avatarImage;
//     final imageToShow = localPickedImage ?? widget.pickedImage;
//     if (imageToShow != null) {
//       avatarImage = FileImage(imageToShow);
//     } else if (widget.imageUrl.isNotEmpty) {
//       avatarImage = NetworkImage(widget.imageUrl);
//     } else {
//       avatarImage = const AssetImage("assets/images/master.PNG");
//     }
//     return Center(
//       child: Column(
//         children: [
//           Stack(
//             children: [
//               CircleAvatar(radius: 50, backgroundImage: avatarImage),
//               Positioned(
//                 bottom: 0,
//                 right: 0,
//                 child: GestureDetector(
//                   onTap: pickImage,
//                   child: Container(
//                     padding: const EdgeInsets.all(6),
//                     decoration: const BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Color.fromARGB(255, 229, 234, 236),
//                     ),
//                     child: const Icon(
//                       Icons.camera_alt,
//                       size: 20,
//                       color: Colors.blue,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 8),
//           Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(
//                 widget.name,
//                 style: const TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(width: 8),
//               GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder:
//                           (_) => EditProfilePage(
//                             name: widget.name,
//                             email: widget.email,
//                             phone: widget.phone,
//                             imageUrl: widget.imageUrl,
//                             onSave: (newName, newEmail, newPhone, newImage) {
//                               widget.onEdit(
//                                 newName,
//                                 newEmail,
//                                 newPhone,
//                                 newImage,
//                                 localPickedImage,
//                               );
//                             },
//                           ),
//                     ),
//                   );
//                 },
//                 child: const Icon(Icons.edit, size: 20, color: Colors.grey),
//               ),
//             ],
//           ),
//           const SizedBox(height: 4),
//           Text(
//             widget.email,
//             style: const TextStyle(fontSize: 16, color: Colors.grey),
//           ),
//         ],
//       ),
//     );
//   }
// }