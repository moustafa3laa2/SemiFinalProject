import 'package:flutter/material.dart';
import 'verify_otp_screen.dart';
import 'create_account_screen.dart';
import '../../widgets/button_app.dart';
import '../../widgets/text_field_app.dart';
import '../../widgets/gradient_container.dart';
import '../../widgets/custom_text_rich.dart';
import '../../widgets/custom_text_with_click.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController roleController;

  const LoginScreen({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
    required this.roleController,
  });

  @override
  Widget build(BuildContext context) {
    // هنا بنعمل Controller مؤقت للـ TextField لو عايزين نعرض قيمة موجودة
    final TextEditingController phoneFieldController =
    TextEditingController(text: phoneController.text);

    return Scaffold(
      body: Stack(
        children: [
          // الخلفية
          SizedBox.expand(
            child: Image.asset(
              'assets/images/carr.jpg',
              fit: BoxFit.cover,
            ),
          ),

          const GradientContainer(),

          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextRich(
                  text1: "Welcome ",
                  text2: nameController.text,
                ),

                const SizedBox(height: 60),

                TextFieldApp(
                  title: "Enter your Mobile no",
                  hintText: "Enter phone no",
                  keyboardType: TextInputType.phone,
                  obscureText: false,
                  inputFormatters: const [],
                  controller: phoneFieldController,
                ),

                const SizedBox(height: 20),

                ButtonApp(
                  title: "Get OTP",
                  onPressed: () {
                    // حدث قيمة الـ phoneController بالقيمة اللي المستخدم كتبها
                    phoneController.text = phoneFieldController.text;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => VerifyOtpScreen(
                          nameController: nameController,
                          emailController: emailController,
                          phoneController: phoneController,
                          roleController: roleController,
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),

                CustomTextWithClick(
                  text1: "Create a new ",
                  text2: "account",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CreateAccountScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
