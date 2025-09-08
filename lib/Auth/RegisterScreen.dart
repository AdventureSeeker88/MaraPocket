import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:management/Auth/Controller/AuthController.dart';
import '../BottomBar.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  // Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  // AuthController
  final AuthController authController = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE9F1E7),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(Icons.person_add_alt_1_outlined, size: 80, color: Colors.black87),
              const SizedBox(height: 20),
              const Text(
                "Create Account",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Register to get started",
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              const SizedBox(height: 30),

              _buildTextField("Full Name", Icons.person_outline, controller: nameController),
              const SizedBox(height: 20),
              _buildTextField("Email", Icons.email_outlined, controller: emailController),
              const SizedBox(height: 20),
              _buildTextField("Password", Icons.lock_outline, obscure: true, controller: passwordController),
              const SizedBox(height: 20),
              _buildTextField("Confirm Password", Icons.lock_reset_outlined,
                  obscure: true, controller: confirmPasswordController),
              const SizedBox(height: 30),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD6F579),
                  foregroundColor: Colors.black,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () async {
                  if (passwordController.text.trim() != confirmPasswordController.text.trim()) {
                    Get.snackbar("Error", "Passwords do not match");
                    return;
                  }

                  await authController.registerWithEmail(
                    email: emailController.text.trim(),
                    password: passwordController.text.trim(),
                    name: nameController.text.trim(),
                  );

                  if (authController.firebaseUser.value != null) {
                    Get.offAll(() => const MainWrapper());
                  }
                },
                child: const Text("Register", style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account?", style: TextStyle(color: Colors.grey[700])),
                  TextButton(
                    onPressed: () {
                      Get.back();
                    },
                    child: const Text("Login", style: TextStyle(color: Colors.black)),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, IconData icon,
      {bool obscure = false, required TextEditingController controller}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.grey[600]),
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
