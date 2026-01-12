import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sadaqa_app/core/config/app_prefs.dart';
import 'package:sadaqa_app/core/enums/textfield_type.dart';
import 'package:sadaqa_app/features/auth/presentation/notifiers/login_notifier.dart';
import 'package:sadaqa_app/features/auth/presentation/widgets/button.dart';
import 'package:sadaqa_app/features/auth/presentation/widgets/text.dart';
import 'package:sadaqa_app/features/auth/presentation/widgets/textfield.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController passwordCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final loginState = ref.watch(loginNotifierProvider);

    ref.listen(loginNotifierProvider, (previous, next) {
      next.when(
        data: (response) async {
          final appPrefs = await ref.watch(appPrefsProvider.future);
          if (response != null) {
            appPrefs.setToken(response.data.accessToken);
            if (context.mounted) context.replaceNamed("/");
          }
        },
        error: (error, _) {},
        loading: () {},
      );
    });

    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Войти",
                  style: TextStyle(
                    color: Color(0xFF007FFF),
                    fontSize: 32,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 5),
                SizedBox(
                  width: 300,
                  child: Text(
                    "Мы все имеем возможность помочь кому нибудь, мы просто этого не делаем.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                  ),
                ),
                SizedBox(height: 30),
                AuthTextfield(
                  controller: emailCtrl,
                  label: "Адрес эл.почты",
                  textfieldType: TextfieldType.email,
                ),
                SizedBox(height: 10),
                AuthTextfield(
                  controller: passwordCtrl,
                  label: "Пароль",
                  textfieldType: TextfieldType.password,
                ),
                SizedBox(height: 5),
                Align(
                  alignment: AlignmentGeometry.bottomRight,
                  child: Text("Забыли пароль?"),
                ),
                SizedBox(height: 30),
                loginState.maybeWhen(
                  loading: () =>
                      CircularProgressIndicator(color: Color(0xFF007FFF)),
                  orElse: () => PrimaryButton(
                    buttonLabel: "Вход",
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ref
                            .read(loginNotifierProvider.notifier)
                            .login(emailCtrl.text, emailCtrl.text);
                      }
                    },
                  ),
                ),
                SizedBox(height: 10),
                RegisterText(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
