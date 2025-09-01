import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:myapp/ui/dashboard.dart';
import 'package:myapp/ui/signup.dart';
import 'package:myapp/ui/widgets/akili_btn.dart';
import 'package:myapp/ui/widgets/akili_textfield.dart';
import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormBuilderState>();

  Future<void> _handleLogin() async {
    if (_formKey.currentState!.saveAndValidate()) {
      final email = _formKey.currentState!.value['email'];
      final password = _formKey.currentState!.value['password'];

      final user = ParseUser(email, password, email);
      final response = await user.login();

      if (response.success) {
        Get.snackbar(
          "Success",
          "Logged in successfully",
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.to(() => const Dashboard());
      } else {
        Get.snackbar(
          "Error",
          response.error?.message ?? "Login failed",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          color: Color.fromRGBO(253, 232, 209, 1),
        ),
        width: Get.width,
        height: Get.height,
        child: Column(
          children: [
            // Top Image Banner
            Container(
              width: Get.width * 0.6,
              height: Get.height * 0.35,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('img/banner2.png'),
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // Form Section
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Color.fromRGBO(255, 248, 238, 1),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35),
                    topRight: Radius.circular(35),
                  ),
                ),
                width: Get.width,
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                child: SingleChildScrollView(
                  child: FormBuilder(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Text(
                          "Sign In",
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 20),

                        // Email Field
                        AkiliTextfield(
                          name: "email",
                          hintText: "Enter email",
                          prefixIcon: Icons.person,
                          labelText: "Email",
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 10),

                        // Password Field
                        AkiliTextfield(
                          name: "password",
                          hintText: "Enter password",
                          prefixIcon: Icons.lock,
                          labelText: "Password",
                          keyboardType: TextInputType.text,
                          obscureText: true,
                        ),

                        // Forgot Password
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton(
                            onPressed: () {},
                            child: const Text(
                              "Forgot Password?",
                              style: TextStyle(
                                color: Color.fromRGBO(253, 94, 0, 1),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Login Button
                        AkiliButton(
                          text: "Login",
<<<<<<< HEAD
                          onPressed: _handleLogin,
=======
                          onPressed: () async {
                            //add login logic
                            if (_formKey.currentState!.saveAndValidate()) {
                              var password =
                                  _formKey.currentState!.value['password'];
                              var emailAddress =
                                  _formKey.currentState!.value['email'];

                              var user = ParseUser(
                                emailAddress,
                                password,
                                emailAddress,
                              );
                              var response = await user.login();

                              if (response.success) {
                                Get.to(() => Dashboard());
                                Get.snackbar(
                                  "Success",
                                  "Logged in successfully",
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
>>>>>>> da2f08b9fdd739639a5f29340f2474fd6bb59d6f
                        ),
                        const SizedBox(height: 10),

                        // Create Account Button
                        Container(
                          width: MediaQuery.of(context).size.width * 0.75,
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: const Color.fromRGBO(253, 94, 0, 1),
                              width: 1,
                            ),
                          ),
                          child: TextButton(
<<<<<<< HEAD
                            onPressed: () {
                              Get.to(() => const Signup());
=======
                            onPressed: () async {
                              Get.to(() => Signup());
>>>>>>> da2f08b9fdd739639a5f29340f2474fd6bb59d6f
                            },
                            child: const Text(
                              "Create Account",
                              style: TextStyle(
                                color: Color.fromRGBO(253, 94, 0, 1),
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
