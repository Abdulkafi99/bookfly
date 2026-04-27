import 'package:bookfly/src/layout/app_layout.dart';

import 'package:bookfly/src/modules/login/cubit/login_cubit.dart';

import 'package:bookfly/src/shared/components/components.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginState>(listener: (context, state) {
        if (state is LoginLoading) {
          circularProgress(context);
        }
        if (state is LoginSuccess) {
          Navigator.of(context, rootNavigator: true).pop();
          navigateTo(context, const AppLayout());
        }
        if (state is LoginFailure) {
          Navigator.pop(context);
          FocusManager.instance.primaryFocus?.unfocus();
          showSnackBar(
              context: context,
              message: state.error,
              duration: 3,
              icon: Icons.error_outline);
        }
      }, builder: (context, state) {
        return Stack(children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
                    colors: [Colors.black, Colors.black12],
                    begin: Alignment.bottomCenter,
                    end: Alignment.center)
                .createShader(
              bounds,
            ),
            blendMode: BlendMode.darken,
            child: Container(
              decoration: const BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage('assets/images/elev2.jpg'))),
            ),
          ),
          Scaffold(
              backgroundColor: Colors.transparent,
              body: SafeArea(
                  child: SingleChildScrollView(
                      child: Column(children: [
                const SizedBox(
                  height: 300,
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 100),
                      child: Text(
                        '',
                        style: TextStyle(
                            fontSize: 48, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                Form(
                    key: LoginCubit.get(context).formKey,
                    child: SingleChildScrollView(
                        child:
                            Column(mainAxisSize: MainAxisSize.min, children: [
                      Padding(
                          padding: const EdgeInsets.all(8),
                          child: defaultFormField(
                              prefix: Icons.person,
                              hint: 'Username or Email',
                              controller:
                                  LoginCubit.get(context).usernameController,
                              type: TextInputType.text,
                              validate: (val) {
                                if (val!.isEmpty) {
                                  return 'Enter Your Username or Email';
                                }
                                return null;
                              })),
                      const SizedBox(
                        height: 8,
                      ),
                      Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: defaultFormField(
                              prefix: Icons.password,
                              hint: 'Password',
                              controller:
                                  LoginCubit.get(context).passwordController,
                              type: TextInputType.visiblePassword,
                              suffix: LoginCubit.get(context).suffix,
                              isPassword: LoginCubit.get(context).isPassword,
                              suffixPressed: () {
                                LoginCubit.get(context)
                                    .changePasswordVisibility();
                              },
                              validate: (val) {
                                if (val!.isEmpty) {
                                  return 'Enter Your Password';
                                }
                                return null;
                              }))
                    ]))),
                const SizedBox(height: 7),
                Column(children: [
                  const SizedBox(
                    height: 14,
                  ),
                  Center(
                      child: buildButton(
                          text: 'LOGIN',
                          fontSize: 20,
                          backgroundColor: Colors.grey,
                          borderColor: Colors.blue,
                          radius: 20.0,
                          function: () {
                            if (LoginCubit.get(context)
                                .formKey
                                .currentState!
                                .validate()) {
                              LoginCubit.get(context).loginUser();
                            }
                          }))
                ])
              ]))))
        ]);
      }),
    );
  }
}
