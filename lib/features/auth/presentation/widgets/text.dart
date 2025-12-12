import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RegisterText extends StatelessWidget {
  const RegisterText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: "Нет аккаунта?",
            style: TextStyle(
              color: Color(0xFF3B4054),
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          TextSpan(
            text: " Зарегистрируйся",
            style: TextStyle(
              color: Color(0xFF007FFF),
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                context.goNamed("signup");
              },
          ),
        ],
      ),
    );
  }
}
