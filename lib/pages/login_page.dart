import 'package:flutter/material.dart';
import 'package:foodelivery/components/my_button.dart';
import 'package:foodelivery/components/my_textfield.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //logo
            Icon(
              Icons.lock_open_rounded,
              size: 100,
              color: Theme.of(context).colorScheme.inversePrimary,
            ),

            const SizedBox(height: 20),
            //message, app slogan
            Text(
              'Food Delivery App',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),

            const SizedBox(height: 25),
            //email textfield
            MyTextfield(
              hintText: "Email",
              obscureText: false,
              controller: emailController,
            ),

            //password textfield
            const SizedBox(height: 10),
            MyTextfield(
              hintText: "Password",
              obscureText: true,
              controller: passwordController,
            ),

            //signin button
            MyButton(onTap: () {}, text: "Sign In")

            //not a member? regist now
          ],
        ),
      ),
    );
  }
}
