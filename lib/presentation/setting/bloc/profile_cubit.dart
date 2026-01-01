import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class ProfileImageCubit extends Cubit<String?> {
  ProfileImageCubit() : super(null);

  // رفع الصورة على Cloudinary
  Future<void> uploadImage(File imageFile) async {
    try {
      String cloudName = 'deowpgtwk';
      String uploadPreset = 'flutter_unsigned';
      String folder = 'profile';

      var uri = Uri.parse(
        'https://api.cloudinary.com/v1_1/$cloudName/image/upload',
      );

      var request =
          http.MultipartRequest('POST', uri)
            ..fields['upload_preset'] = uploadPreset
            ..fields['folder'] = folder
            ..files.add(
              await http.MultipartFile.fromPath('file', imageFile.path),
            );

      var response = await request.send();
      var responseData = await response.stream.bytesToString();
      var jsonData = json.decode(responseData);

      if (response.statusCode == 200) {
        String imageUrl = jsonData['secure_url'];
        emit(imageUrl); // تحديث الـ UI
        await _saveUrlLocally(imageUrl);
        print('✅ Image uploaded: $imageUrl');
      } else {
        print('❌ Upload failed: $jsonData');
      }
    } catch (e) {
      print('🔥 Error uploading image: $e');
    }
  }

  // تخزين الرابط محليًا
  Future<void> _saveUrlLocally(String url) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profile_image', url);
  }

  // جلب الرابط عند فتح التطبيق
  Future<void> loadImageFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final url = prefs.getString('profile_image');
    if (url != null) emit(url);
  }
}
