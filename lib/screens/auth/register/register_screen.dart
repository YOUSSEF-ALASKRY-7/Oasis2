import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oisis2/screens/auth/login/login_screen.dart';
import 'package:oisis2/screens/auth/register/register_controller.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // استدعاء الكنترولر
    final controller = Get.put(RegisterController());

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5E8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5E8),
        elevation: 0,
        centerTitle: true,
        title: Image.asset(
          'assets/images/oasis logo.png',
          height: 40,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Header Section
              const Text(
                'WELCOME TO OASIS',
                style: TextStyle(
                  fontSize: 12,
                  letterSpacing: 2,
                  color: Color(0xFF8B8B5E),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Join the Oasis',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Curating a lifestyle of refreshing,\nminimalist luxury starting with your\nprofile.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF707050),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 32),

              // The White Form Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    )
                  ],
                ),
                child: Form(
                  key: controller.registerFormKey, // ربط الـ Key
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInputField(
                        'FULL NAME',
                        'Lional Messi ',
                        controller: controller.nameController,
                        validator: (value) =>
                        value!.isEmpty
                            ? 'Name is required'
                            : null,
                      ),
                      const SizedBox(height: 20),
                      _buildInputField(
                        'EMAIL ADDRESS',
                        'Messi@oasis.com',
                        controller: controller.emailController,
                        validator: (value) =>
                        !GetUtils.isEmail(value!)
                            ? 'Enter a valid email'
                            : null,
                      ),
                      const SizedBox(height: 20),
                      // حقل الباسورد مع Obx لتغيير الحالة
                      Obx(() =>
                          _buildInputField(
                            'PASSWORD',
                            '••••••••',
                            obscure: !controller.isPasswordVisible.value,
                            controller: controller.passwordController,
                            suffixIcon: IconButton(
                              icon: Icon(
                                  controller.isPasswordVisible.value ? Icons
                                      .visibility : Icons.visibility_off,
                                  size: 18),
                              onPressed: controller.togglePasswordVisibility,
                            ),
                            validator: (value) =>
                            value!.length < 6
                                ? 'Password too short'
                                : null,
                          )),
                      const SizedBox(height: 20),
                      Obx(() =>
                          _buildInputField(
                            'CONFIRM PASSWORD',
                            '••••••••',
                            obscure: !controller.isConfirmPasswordVisible.value,
                            controller: controller.confirmPasswordController,
                            suffixIcon: IconButton(
                              icon: Icon(
                                  controller.isConfirmPasswordVisible.value
                                      ? Icons.visibility
                                      : Icons.visibility_off, size: 18),
                              onPressed: controller
                                  .toggleConfirmPasswordVisibility,
                            ),
                            validator: (value) =>
                            value != controller.passwordController.text
                                ? 'Passwords don\'t match'
                                : null,
                          )),
                      const SizedBox(height: 24),

                      // Create Account Button
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () => controller.register(),
                          // استدعاء دالة التسجيل
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6B8E4E),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            elevation: 0,
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Create Account',
                                style: TextStyle(fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                              SizedBox(width: 8),
                              Icon(Icons.arrow_forward, size: 18,
                                  color: Colors.white),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),
              const Text('OR SIGN UP WITH', style: TextStyle(
                  fontSize: 10, letterSpacing: 1.5, color: Colors.black45)),
              const SizedBox(height: 20),


              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {

                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: Colors.black12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: Image.asset(
                        "assets/images/Google.png",
                        height: 20,
                        width: 20,
                      ),
                      label: const Text('Google',
                          style: TextStyle(
                              color: Colors.black87,
                              fontWeight: FontWeight.w500)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {

                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFF1877F2),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: const Icon(Icons.facebook,
                          color: Colors.white, size: 20),
                      label: const Text('Facebook',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => Get.off(LoginScreen()),
                child: const Text(
                  "Do you have an account? Login",
                  style: TextStyle(
                    color: Color(0xFF4A7A3A),
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
  SizedBox(height: 8,),
            ],
          ),
        ),
      ),
    );
  }

  // تعديل الـ Helper Method ليدعم الـ Controller والـ Validator
  Widget _buildInputField(String label,
      String hint, {
        bool obscure = false,
        TextEditingController? controller,
        Widget? suffixIcon,
        String? Function(String?)? validator,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.black45,
              letterSpacing: 1),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: obscure,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.black26),
            filled: true,
            fillColor: const Color(0xFFF2F2E6),
            suffixIcon: suffixIcon,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 16),
          ),
        ),
      ],
    );
  }

}