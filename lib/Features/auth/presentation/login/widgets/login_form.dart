import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:healthy_app/Features/auth/presentation/login/view_model/login_event.dart';
import 'package:healthy_app/Features/auth/presentation/login/view_model/login_state.dart';
import 'package:healthy_app/Features/auth/presentation/login/view_model/login_view_model.dart';
import 'package:healthy_app/Features/auth/presentation/login/widgets/email_field.dart';
import 'package:healthy_app/Features/auth/presentation/login/widgets/login_submit_button.dart';
import 'package:healthy_app/Features/auth/presentation/login/widgets/password_field.dart';
import 'package:healthy_app/core/extension/context_extension.dart';
import 'package:healthy_app/core/helpers/form_validators.dart';
import 'package:healthy_app/gen/assets.gen.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool get _isFormValid {
    final emailError = FormValidators.validateEmail(
      context,
      _emailController.text,
    );
    final passwordError = FormValidators.validateLoginPassword(
      context,
      _passwordController.text,
    );
    return emailError == null && passwordError == null;
  }
  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<LoginViewModel>();

    return Form(
        key: _formKey,
        child: BlocBuilder<LoginViewModel, LoginState>(
            builder: (context, state) {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 32),
                    Image.asset(
                      Assets.images.login.path,
                      height: MediaQuery.of(context).size.height * 0.25,
                    ),
                    const SizedBox(height: 32),
                    EmailField(
                      controller: _emailController,
                      onChanged: () {
                        setState(() {});
                        viewModel.doIntent(UserTypingEvent());
                      },
                    ),
                    const SizedBox(height: 16),
                    PasswordField(
                      controller: _passwordController,
                      onChanged: () {
                        setState(() {});
                        viewModel.doIntent(UserTypingEvent());
                      },
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                        },
                        child: Text(context.l10n.forgetPassword),
                      ),
                    ),
                    const SizedBox(height: 16),
                    LoginSubmitButton(
                      isLoading: state.loginState?.isLoading == true,
                      enabled: _isFormValid,
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          viewModel.doIntent(
                            LoginButtonClickedEvent(
                              email: _emailController.text,
                              password: _passwordController.text,
                            ),
                          );
                        }
                      },
                    ),
                    //  const SizedBox(height: 16),
                    // buildSignUpRow(),
                    // const SizedBox(height: 8),
                    // buildORText(),
                    // const SizedBox(height: 16),
                    // buildGoogleSignInButton(),
                     const SizedBox(height: 16),
                    //   Center(child: LanguageSwitch()),
                    const SizedBox(height: 16),
                  ],
                ),
              );

            }
        ));
  }


//   Widget buildSignUpRow() {
//     return Row(
//       children: [
//         Expanded(
//           child: Text(appLocalizations.dontHaveAccount,
//               style: Theme.of(context).textTheme.bodyLarge),
//         ),
//         TextButton(
//           onPressed: () {
//             Navigator.pushNamed(context, RegisterScreen.routeName);
//           },
//           child: Text(appLocalizations.createAccount),
//         ),
//       ],
//     );
//   }
//
//   Widget buildORText() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 32.0),
//       child: Row(
//         children: [
//           const Expanded(child: Divider()),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8.0),
//             child: Text(appLocalizations.or,
//                 style: Theme.of(context).textTheme.labelMedium),
//           ),
//           const Expanded(child: Divider()),
//         ],
//       ),
//     );
//   }
//
//   Widget buildGoogleSignInButton() {
//     return FilledButton(
//       onPressed: () async {
//         try {
//           final provider = GoogleSignInProvider();
//           final userCredential = await provider.signInWithGoogle();
//
//           if (userCredential != null) {
//             Navigator.pushReplacementNamed(context, HomeScreen.routeName);
//           } else {
//             showMessage(context, appLocalizations.loginFailed,
//                 type: MessageType.error);
//           }
//         } catch (e) {
//           showMessage(context, '${appLocalizations.error}: $e',
//               type: MessageType.error);
//         }
//       },
//       style: FilledButton.styleFrom(
//         backgroundColor: Colors.transparent,
//         foregroundColor: Theme.of(context).primaryColor,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//           side: BorderSide(color: Theme.of(context).primaryColor),
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Brand(Brands.google),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Text(
//               textAlign: TextAlign.center,
//               appLocalizations.googleLogin,
//               softWrap: true,
//               maxLines: null,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
}
