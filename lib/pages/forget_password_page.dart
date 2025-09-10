import 'package:flutter/material.dart';
import 'package:social_media_app/components/my_elevated_button.dart';
import 'package:social_media_app/components/my_text_button.dart';
import 'package:social_media_app/components/my_text_field.dart';
import 'package:social_media_app/pages/login_page.dart';
import 'package:social_media_app/pages/register_page.dart';
import 'package:social_media_app/services/auth/firebase_auth.dart';

class ForgetPasswordPage extends StatefulWidget {
  const ForgetPasswordPage({super.key});

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  final TextEditingController email = TextEditingController();
  void sendLink() {
    AuthService().foregtPassword(email.text);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(title: Text("Link sent successfully"));
      },
    );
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
                text: 'Enter your Email',
                textController: email,
              ),
            ),

            MyElevatedButton(text: 'Send the link', onPressed: sendLink),

            Padding(
              padding: const EdgeInsets.only(left: 85.0, top: 20),
              child: Row(
                children: [
                  Text(
                    "Already have an account?",
                    style: TextStyle(fontSize: 17),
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
            Row(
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
          ],
        ),
      ),
    );
  }
}
