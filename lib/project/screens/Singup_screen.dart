import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final Color primaryColor = const Color(0xFF8A2373);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  _buildLabel("Full Name"),
                  _buildTextField("Enter your name",
                      'Asset/images/user_icon.png'
                  ),

                  const SizedBox(height: 20),
                  _buildLabel("Phone Number"),
                  _buildTextField("+92 000-000-000",
                      'Asset/images/phone_icon.png'
                  ),
                  const SizedBox(height: 20),
                  _buildLabel("Email Address"),
                  _buildTextField("Enter Address", 'Asset/images/email.png'),

                  const SizedBox(height: 20),
                  _buildLabel("Password"),
                  _buildTextField("********", 'Asset/images/lock.png', isPassword: true),

                  const SizedBox(height: 40),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)
                        ),
                      ),
                      onPressed: () {},
                      child: const Text("Sign Up",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18)
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Already have an account? "),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Text(
                          "LogIn",
                          style: TextStyle(
                              color: primaryColor,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Align(
      alignment: Alignment.topRight,
      child: Transform.translate(
        offset: const Offset(40, 0),
        child: Image.asset(
          'Asset/images/img_5.png',
          width: 250,
          height: 250,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
  Widget _buildLabel(String text) {
    return Text(text, style: const TextStyle(
        color: Colors.grey,
        fontSize: 14)
    );
  }

  Widget _buildTextField(String hint, String iconPath, {bool isPassword = false}) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Image.asset(
              iconPath,
              width: 20,
              height: 20,
              errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.error_outline, size: 20);
          }),
        ),

        enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(
            color: Colors.grey.shade300)),
        focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                color: primaryColor)),
      ),
    );
  }
}