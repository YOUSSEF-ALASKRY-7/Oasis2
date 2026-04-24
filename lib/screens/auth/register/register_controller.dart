import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  // Global Key للتحقق من صحة الحقول (Form Validation)
  final GlobalKey<FormState> registerFormKey = GlobalKey<FormState>();

  // المتحكمات في النصوص (Text Editing Controllers)
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;

  // متغيرات للتحكم في إظهار/إخفاء كلمة المرور
  var isPasswordVisible = false.obs;
  var isConfirmPasswordVisible = false.obs;

  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // وظيفة تبديل رؤية كلمة المرور
  void togglePasswordVisibility() => isPasswordVisible.value = !isPasswordVisible.value;
  void toggleConfirmPasswordVisibility() => isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;

  // وظيفة التسجيل
  void register() {
    if (emailController.text.isEmpty || passwordController.text.isEmpty||nameController.text.isEmpty||confirmPasswordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill all fields',
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade800,
        snackPosition: SnackPosition.TOP,
      );
      return;
    }
    if (registerFormKey.currentState!.validate()) {
      // هنا تضع منطق إرسال البيانات للسيرفر
      Get.snackbar(
        "Success",
        "Account created successfully!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF6B8E4E),
        colorText: Colors.white,
      );
    }
  }
}