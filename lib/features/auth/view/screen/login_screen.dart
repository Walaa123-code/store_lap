import 'package:flutter/material.dart';
import 'package:product_laptop/features/auth/view/screen/register_screen.dart';
import 'package:product_laptop/features/auth/view/widget/gender_selection.dart';
import 'package:product_laptop/home_screen.dart';
import '../widget/custom_text_form.dart';
import '../widget/validator.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.pink.shade100,
          title: const Text(
            "Login",
            style: TextStyle(
              fontSize: 26,
            ),
          ),
        ),
        body: Column(
          children: [
            CustomTextForm(
                textInputType: TextInputType.emailAddress,
                validator: (email) {
                  if (email!.isEmpty) {
                    return MyValidators.emailValidator(email);
                  }
                },
                formKey: formKey,
                label: "Email",
                hintText: 'enter your email',
                prefixIcon: Icons.email,
                controller: email),
            SizedBox(
              height: 20,
            ),
            CustomTextForm(
                textInputType: TextInputType.name,
                validator: (password) {
                  if (password!.length < 10) {
                    return MyValidators.emailValidator(password);
                  }
                  return null;
                },
                formKey: formKey,
                label: "Password",
                hintText: 'enter your password',
                prefixIcon: Icons.password,
                controller: password),
            IconButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    // print(email.text);
                  }
                },
                icon: IconButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => HomeScreen()));
                          }, icon: const Icon(Icons.login_outlined))),
          ],
        ));
  }
}
