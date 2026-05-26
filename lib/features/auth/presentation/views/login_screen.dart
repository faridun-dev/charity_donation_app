import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sadaqa_app/core/enums/textfield_type.dart';
import 'package:sadaqa_app/features/auth/presentation/viewmodels/login_viewmodel.dart';
import 'package:sadaqa_app/features/auth/presentation/widgets/auth_textfield.dart';
import 'package:sadaqa_app/features/auth/presentation/widgets/register_text.dart';
import 'package:sadaqa_app/shared/widgets/primary_button.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginViewModelProvider);

    ref.listen(loginViewModelProvider, (_, next) {
      if (next.isSuccess && context.mounted) {
        context.replaceNamed("home");
      }
      if (next.hasError && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(next.errorMessage!)));
      }
    });

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Войти",
                  style: TextStyle(color: Color(0xFF007FFF), fontSize: 32, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 5),
                const SizedBox(
                  width: 300,
                  child: Text(
                    "Мы все имеем возможность помочь кому нибудь, мы просто этого не делаем.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                  ),
                ),
                const SizedBox(height: 30),
                AuthTextfield(controller: _emailCtrl, label: "Адрес эл.почты", textfieldType: TextfieldType.email),
                const SizedBox(height: 10),
                AuthTextfield(controller: _passwordCtrl, label: "Пароль", textfieldType: TextfieldType.password),
                const SizedBox(height: 5),
                const Align(alignment: AlignmentDirectional.centerEnd, child: Text("Забыли пароль?")),
                const SizedBox(height: 30),
                if (state.isLoading)
                  const CircularProgressIndicator(color: Color(0xFF007FFF))
                else
                  PrimaryButton(
                    buttonLabel: "Вход",
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ref.read(loginViewModelProvider.notifier).login(_emailCtrl.text, _passwordCtrl.text);
                      }
                    },
                  ),
                const SizedBox(height: 10),
                const RegisterText(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
