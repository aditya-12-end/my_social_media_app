import 'package:flutter/material.dart';
import 'package:social_media_app/pages/post_page.dart';
import 'package:social_media_app/services/auth/firebase_auth.dart';
import 'package:social_media_app/components/my_elevated_button.dart';
import 'package:social_media_app/components/my_text_button.dart';
import 'package:social_media_app/components/my_text_field.dart';
import 'package:social_media_app/pages/forget_password_page.dart';
import 'package:social_media_app/pages/register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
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

  void singIn() async {
    final authService = AuthService();
    try {
      await authService.signInWithEmailPassword(
        emailController.text,
        passwordController.text,
        usernameController.text,
      );
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return PostPage();
          },
        ),
      );
    } catch (e) {
      showDialog(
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
            Align(
              alignment: AlignmentGeometry.centerRight,
              child: MyTextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return ForgetPasswordPage();
                      },
                    ),
                  );
                },
                text: 'Forget Password',
              ),
            ),
            MyElevatedButton(text: 'Login', onPressed: singIn),
            Padding(
              padding: const EdgeInsets.only(top: 40.0),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 100),
                    child: Text(
                      'New to our app?',
                      style: TextStyle(fontSize: 17),
                    ),
                  ),
                  MyTextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return RegisterPage();
                          },
                        ),
                      );
                    },
                    text: 'Register',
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
