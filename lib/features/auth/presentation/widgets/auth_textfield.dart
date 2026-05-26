import 'package:flutter/material.dart';
import 'package:sadaqa_app/core/enums/textfield_type.dart';

class AuthTextfield extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final TextfieldType textfieldType;

  const AuthTextfield({super.key, required this.controller, required this.label, required this.textfieldType});

  @override
  State<AuthTextfield> createState() => _AuthTextfieldState();
}

class _AuthTextfieldState extends State<AuthTextfield> {
  bool _passwordVisible = false;

  @override
  Widget build(BuildContext context) {
    final icon = Icon(
      widget.textfieldType == TextfieldType.email ? Icons.alternate_email_rounded : Icons.lock_outline_rounded,
    );

    return TextFormField(
      validator: (value) => (value == null || value.isEmpty) ? "Заполните поле" : null,
      controller: widget.controller,
      obscureText: widget.textfieldType == TextfieldType.password && !_passwordVisible,
      keyboardType: widget.textfieldType == TextfieldType.email ? TextInputType.emailAddress : TextInputType.text,
      decoration: InputDecoration(
        hintText: widget.label,
        hintStyle: const TextStyle(color: Colors.black, fontWeight: FontWeight.w300, fontSize: 16),
        prefixIcon: icon,
        suffixIcon: widget.textfieldType == TextfieldType.password
            ? IconButton(
                onPressed: () => setState(() => _passwordVisible = !_passwordVisible),
                icon: Icon(_passwordVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined),
              )
            : null,
        filled: true,
        fillColor: const Color(0xFFE5E4E2),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: const BorderSide(color: Color(0xFF007FFF)),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: const BorderSide(color: Color(0xFFED1B24)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: const BorderSide(color: Color(0xFF007FFF)),
        ),
      ),
    );
  }
}
