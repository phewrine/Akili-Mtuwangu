import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:myapp/ui/login.dart';
import 'package:myapp/ui/widgets/akili_btn.dart';
import 'package:myapp/ui/widgets/akili_textfield.dart';
import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final formKey = GlobalKey<FormBuilderState>();

  final TextEditingController emailAddressController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool passwordsMatch = true;

  @override
  void initState() {
    super.initState();
    confirmPasswordController.addListener(() {
      setState(() {
        passwordsMatch = passwordController.text == confirmPasswordController.text;
      });
    });
  }

  @override
  void dispose() {
    emailAddressController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _signup() async {
    FocusScope.of(context).unfocus();

    if (!passwordsMatch) {
      Get.snackbar("Error", "Passwords do not match",
          snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red);
      return;
    }

    if (passwordController.text.length < 6 ||
        !passwordController.text.contains(RegExp(r'[A-Z]')) ||
        !passwordController.text.contains(RegExp(r'[a-z]')) ||
        !passwordController.text.contains(RegExp(r'[0-9]'))) {
      Get.snackbar("Error",
          "Password must contain at least 6 characters, including upper + lowercase and numbers.",
          snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red);
      return;
    }

    final user = ParseUser(
      emailAddressController.text.trim(),
      passwordController.text.trim(),
      emailAddressController.text.trim(),
    );

    final response = await user.create();

    if (response.success) {
      Get.offAll(() => const Login());
      Get.snackbar("Success", "Account created successfully",
          snackPosition: SnackPosition.BOTTOM);
    } else {
      Get.snackbar("Error", response.error?.message ?? "Signup failed",
          snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFDF3E4),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: FormBuilder(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Create Account',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),

                AkiliTextfield(
<<<<<<< HEAD
                  textEditingController: emailAddressController,
=======
                  textEditingController: emailController,
>>>>>>> da2f08b9fdd739639a5f29340f2474fd6bb59d6f
                  keyboardType: TextInputType.emailAddress,
                  labelText: "Email",
                  name: 'email',
                  hintText: 'mate@icloud.com',
                  prefixIcon: Icons.email_outlined,
                ),
                const SizedBox(height: 20),

                AkiliTextfield(
                  textEditingController: passwordController,
                  keyboardType: TextInputType.text,
                  labelText: "Password",
                  name: 'password',
                  obscureText: true,
                  hintText: '*********',
                  
                  prefixIcon: Icons.lock_outline,
                ),
                const SizedBox(height: 10),
                const Text(
                  'Password must contain at least 6 characters, including upper + lowercase and numbers.',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 20),

                AkiliTextfield(
                  textEditingController: confirmPasswordController,
                  keyboardType: TextInputType.text,
                  textEditingController: confirmPasswordController,
                  labelText: "Confirm Password",
                  name: 'confirmpassword',
                  hintText: '*********',
                  prefixIcon: Icons.lock_outline,
                  obscureText: true,
                ),
                if (!passwordsMatch)
                  const Padding(
                    padding: EdgeInsets.only(top: 8.0),
                    child: Text(
                      'Passwords do not match',
                      style: TextStyle(fontSize: 12, color: Colors.red),
                    ),
                  ),
                const SizedBox(height: 40),

                Center(
<<<<<<< HEAD
                  child: AkiliButton(text: 'Continue', onPressed: _signup),
=======
                  child: AkiliButton(
                    text: 'Continue',
                    onPressed: () async {
                      // Basic validation
                      if (passwordController.text !=
                          confirmPasswordController.text) {
                        // Show error message
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Passwords do not match'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      } else if (passwordController.text.length < 6 ||
                          !passwordController.text.contains(RegExp(r'[A-Z]')) ||
                          !passwordController.text.contains(RegExp(r'[a-z]')) ||
                          !passwordController.text.contains(RegExp(r'[0-9]'))) {
                        // Show error message
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Password must contain at least 6 characters, including upper + lowercase and numbers.',
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      } else {
                        // Proceed with signup

                        var password = passwordController.text;
                        var emailAddress = emailController.text;

                        var user = ParseUser(
                          emailAddress,
                          password,
                          emailAddress,
                        );
                        var response = await user.signUp();

                        if (response.success) {
                          Get.offAll(() => Login());
                          Get.snackbar(
                            "Success",
                            "Account created successfully",
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        } else {
                          Get.snackbar(
                            "Error",
                            response.error!.message,
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        }
                      }
                    },
                  ),
>>>>>>> da2f08b9fdd739639a5f29340f2474fd6bb59d6f
                ),
                const SizedBox(height: 20),

                Center(
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'By creating an account, you agree to our\n',
                          style: TextStyle(color: Colors.black54, fontSize: 12),
                        ),
                        TextSpan(
                          text: 'Conditions of Use',
                          style: TextStyle(
                            color: Color(0xFFFF5E00),
                            fontSize: 12,
                          ),
                        ),
                        TextSpan(
                          text: ' and ',
                          style: TextStyle(color: Colors.black54, fontSize: 12),
                        ),
                        TextSpan(
                          text: 'Privacy Notice',
                          style: TextStyle(
                            color: Color(0xFFFF5E00),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
