import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../routes/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscure = true;
  bool acceptTerms = true;
  bool loading = false;
  String? error;

  Future<void> _login() async {
    setState(() {
      loading = true;
      error = null;
    });

    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      setState(() {
        loading = false;
        error = "Email and password are required";
      });
      return;
    }

    try {
      await AuthService.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      Navigator.pushReplacementNamed(context, AppRoutes.home);
    } catch (e) {
      setState(() {
        error = e.toString();
      });
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),

              // const Text(
              //   "Welcome Back to",
              //   style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
              // ),
              const Text(
                "Welcome Back to",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 22,
                  fontWeight: FontWeight.w600, // SemiBold
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Image.asset("assets/images/logo_landscape.png", height: 36),
                  // const SizedBox(width: 8),
                  //
                  // RichText(
                  //   text: const TextSpan(
                  //     style: TextStyle(
                  //       fontFamily: 'Poppins',
                  //       fontSize: 22,
                  //       fontWeight: FontWeight.w700, // Bold
                  //     ),
                  //     children: [
                  //       TextSpan(
                  //         text: "Food Br",
                  //         style: TextStyle(color: Colors.black),
                  //       ),
                  //       TextSpan(
                  //         text: "AI",
                  //         style: TextStyle(color: Color(0xFFFF7A2F)),
                  //       ),
                  //       TextSpan(
                  //         text: "n",
                  //         style: TextStyle(color: Colors.black),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                ],
              ),

              const SizedBox(height: 8),

              // const Text(
              //   "Log in to continue your journey",
              //   style: TextStyle(fontSize: 14, color: Colors.grey),
              // ),
              const Text(
                "Log in to continue your journey",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w400, // Regular
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 36),

              // const Text("Email or Username"),
              const Text(
                "Email or Username",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500, // Medium
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                cursorColor: Color(0xFFFF7A2F),
                controller: emailController,
                decoration: InputDecoration(
                  hintText: "Enter your Email",
                  filled: true,
                  fillColor: const Color(0xFFF7F7F7),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // const Text("Password"),
              const Text(
                "Password",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500, // Medium
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                cursorColor: Color(0xFFFF7A2F),
                controller: passwordController,
                obscureText: obscure,
                decoration: InputDecoration(
                  hintText: "Enter your Password",
                  filled: true,
                  fillColor: const Color(0xFFF7F7F7),
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscure ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      setState(() => obscure = !obscure);
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Row(
              //   children: const [
              //     Text("Forgot your password? "),
              //     Text(
              //       "Reset Now",
              //       style: TextStyle(
              //         color: Color(0xFFFF7A2F),
              //         fontWeight: FontWeight.w600,
              //       ),
              //     ),
              //   ],
              // ),
              Row(
                children: const [
                  Text(
                    "Forgot your password? ",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    "Reset Now",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      fontWeight: FontWeight.w600, // SemiBold
                      color: Color(0xFFFF7A2F),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Checkbox(
                    value: acceptTerms,
                    activeColor: const Color(0xFFFF7A2F),
                    onChanged: (v) {
                      setState(() => acceptTerms = v ?? false);
                    },
                  ),
                  // const Text(
                  //   "I accept Terms and Conditions",
                  //   style: TextStyle(fontSize: 13),
                  // ),
                  const Text(
                    "I accept Terms and Conditions",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 24),

              if (error != null)
                // Text(error!, style: const TextStyle(color: Colors.red)),
                Text(
                  error!,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    color: Colors.red,
                  ),
                ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF7A2F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: loading ? null : _login,
                  child: loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      // : const Text(
                      //     "Login",
                      //     style: TextStyle(
                      //       fontSize: 16,
                      //       fontWeight: FontWeight.w600,
                      //       color: Colors.white,
                      //     ),
                      //   ),
                  :const Text(
                    "Login",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w600, // SemiBold
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
