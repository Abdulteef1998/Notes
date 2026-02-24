import 'package:course_php/componets/customtextform.dart';
import 'package:course_php/componets/vaild.dart';
import 'package:course_php/features/auth/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    final formstate = GlobalKey<FormState>();
    final email = TextEditingController();
    final password = TextEditingController();

    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil('/home', (route) => false);
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Container(
            padding: const EdgeInsets.all(10),
            child: state is AuthLoading
                ? Center(child: CircularProgressIndicator())
                : ListView(
                    children: [
                      Form(
                        key: formstate,
                        child: Column(
                          children: [
                            Image.asset(
                              'assets/logo.png',
                              width: 200,
                              height: 200,
                            ),
                            CustomtextformSign(
                              valid: (val) {
                                return validInput(val!, 3, 20);
                              },
                              hint: 'email',
                              myController: email,
                            ),
                            CustomtextformSign(
                              valid: (val) {
                                return validInput(val!, 3, 20);
                              },
                              hint: 'password',
                              myController: password,
                              isPassword: true,
                            ),
                            MaterialButton(
                              color: Colors.blue,
                              textColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 70,
                                vertical: 10,
                              ),
                              onPressed: () {
                                if (formstate.currentState!.validate()) {
                                  context.read<AuthCubit>().login(
                                    email: email.text,
                                    password: password.text,
                                  );
                                }
                              },
                              child: Text('Login'),
                            ),
                            Container(height: 10),
                            InkWell(
                              onTap: () {
                                Navigator.of(context).pushNamed('/signup');
                              },
                              child: Text('Sign up'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
