import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_laptop/features/auth/cubit/auth_state.dart';
import 'package:product_laptop/features/auth/view/screen/login_screen.dart';
import 'package:product_laptop/home_screen.dart';
import '../../cubit/auth_cubit.dart';
import '../widget/custom_text_form.dart';
import '../widget/gender_selection.dart';
import '../widget/validator.dart';

class RegisterScreen extends StatelessWidget {
  GlobalKey<FormState> formKey = GlobalKey();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController idController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade100,
      body: SingleChildScrollView(
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is RegisterSuccessState) {
              if (state.data["status"] == "success") {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  backgroundColor: Colors.teal,
                  content: Text(state.data["message"]),
                ));
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => LoginScreen()));
              }
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                SizedBox(
                  height: 100,
                ),
                CustomTextForm(
                    textInputType: TextInputType.name,
                    validator: (value) {
                      return MyValidators.displayNameValidator(value);
                    },
                    formKey: formKey,
                    label: "name",
                    hintText: "enter your name",
                    prefixIcon: Icons.person,
                    controller: nameController),
                CustomTextForm(
                    textInputType: TextInputType.emailAddress,
                    validator: (value) {
                      return MyValidators.emailValidator(value);
                    },
                    formKey: formKey,
                    label: "email",
                    hintText: "enter your email",
                    prefixIcon: Icons.email_outlined,
                    controller: emailController),
                CustomTextForm(
                    textInputType: TextInputType.name,
                    validator: (value) {
                      return MyValidators.passwordValidator(value);
                    },
                    formKey: formKey,
                    label: "password",
                    hintText: "enter your password",
                    prefixIcon: Icons.lock,
                    controller: passwordController),
                CustomTextForm(
                    textInputType: TextInputType.phone,
                    validator: (value) {
                      return MyValidators.phoneValidator(value);
                    },
                    formKey: formKey,
                    label: "phone",
                    hintText: "enter your phone",
                    prefixIcon: Icons.phone,
                    controller: phoneController),
                CustomTextForm(
                    textInputType: TextInputType.number,
                    validator: (value) {
                      return MyValidators.nationalIdValidator(value);
                    },
                    formKey: formKey,
                    label: "Id",
                    hintText: "enter your Id",
                    prefixIcon: Icons.sim_card,
                    controller: idController),
                GenderSelection(genderController: genderController),
                IconButton(
                    onPressed: () {
                      AuthCubit.get(context).registerCubit(
                          name: nameController.text,
                          phone: phoneController.text,
                          email: emailController.text,
                          nationalId: idController.text,
                          password: passwordController.text,
                          gender: genderController.text);
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>LoginScreen()));
                    },
                    icon: Icon(Icons.login))
              ],
            );
          },
        ),
      ),
    );
  }
}
