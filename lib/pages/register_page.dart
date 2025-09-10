import 'package:flutter/material.dart';
import 'package:social_media_app/services/auth/firebase_auth.dart';
import 'package:social_media_app/components/my_elevated_button.dart';
import 'package:social_media_app/components/my_text_button.dart';
import 'package:social_media_app/components/my_text_field.dart';
import 'package:social_media_app/pages/login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void singUp() async {
    final authService = AuthService();
    try {
      await authService.signUpWithEmailPassword(
        emailController.text,
        passwordController.text,
        usernameController.text,
      );
      await showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(title: Text('Account Added!'));
        },
      );
    } catch (e) {
      showDialog(
        // ignore: use_build_context_synchronously
        context: context,
        builder: (context) {
          return AlertDialog(title: Text(e.toString()));
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 201, 198, 198),
      body: Center(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 200.0),
              child: Icon(Icons.interests_sharp, size: 100),
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "S O C I A L S",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: MyTextField(
                obscureText: false,
                text: 'Enter your Username',
                textController: usernameController,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: MyTextField(
                obscureText: false,
                text: 'Enter your Email',
                textController: emailController,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: MyTextField(
                obscureText: true,
                text: 'Enter your Password',
                textController: passwordController,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: MyElevatedButton(onPressed: singUp, text: 'Register'),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 40.0, left: 40),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 100),
                    child: Text('Go back?', style: TextStyle(fontSize: 17)),
                  ),
                  MyTextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return LoginPage();
                          },
                        ),
                      );
                    },
                    text: 'Login',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
