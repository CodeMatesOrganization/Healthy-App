import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:healthy_app/Features/auth/presentation/login/view_model/login_view_model.dart';
import 'package:healthy_app/Features/auth/presentation/login/widgets/login_body.dart';
import 'package:healthy_app/core/di/di.dart';
import 'package:healthy_app/core/extension/context_extension.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 50,
        titleSpacing: 0,
        title: Text((context).l10n.login),
        leading: InkWell(
          onTap: () {
            context.pop();
          },
          child: const Icon(Icons.arrow_back_ios),
        ),
      ),
      body: BlocProvider(
        create: (context) => getIt<LoginViewModel>(),
        child: LoginScreenBody(),
      ),
    );
  }
}
