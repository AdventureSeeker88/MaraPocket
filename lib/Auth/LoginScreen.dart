import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:management/Auth/Controller/AuthController.dart';
import '../BottomBar.dart';
import 'RegisterScreen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  // Text controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Auth controller
  final AuthController authController = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE9F1E7),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Logo
            Image.asset(
              "assets/logo_2.png",
              height: 300,
            ),

            const Text(
              "Welcome Back",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Login to continue",
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 30),

            // Email Input
            _buildTextField("Email", Icons.email_outlined,
                controller: emailController),
            const SizedBox(height: 20),

            // Password Input
            _buildTextField("Password", Icons.lock_outline,
                obscure: true, controller: passwordController),
            const SizedBox(height: 30),

            // Login Button (Email + Password)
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
                await authController.signInWithEmail(
                  email: emailController.text.trim(),
                  password: passwordController.text.trim(),
                );

                /// Only navigate if login succeeded
                if (authController.firebaseUser.value != null) {
                  Get.offAll(() => const MainWrapper());
                } else {
                  Get.snackbar("Login Failed", "Invalid email or password");
                }
              },
              child: const Text("Login", style: TextStyle(fontSize: 18)),
            ),

            const SizedBox(height: 15),

            // Google Sign-In Button
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                side: const BorderSide(color: Colors.grey),
              ),
              onPressed: () async {
                await authController.signInWithGoogle();

                /// Only navigate if login succeeded
                if (authController.firebaseUser.value != null) {
                  Get.offAll(() => const MainWrapper());
                } else {
                  Get.snackbar("Login Failed", "Google sign-in unsuccessful");
                }
              },
              icon: Image.asset(
                "assets/Google.png",
                height: 24,
                width: 24,
              ),
              label: const Text(
                "Sign in with Google",
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),
            ),

            const SizedBox(height: 20),

            // Register Link
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account?",
                    style: TextStyle(color: Colors.grey[700])),
                TextButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => RegisterScreen()));
                  },
                  child: const Text("Register",
                      style: TextStyle(color: Colors.black)),
                ),
              ],
            )
          ],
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
        contentPadding:
        const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
