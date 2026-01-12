import 'package:flutter/material.dart';
import 'package:sadaqa_app/core/enums/textfield_type.dart';

class AuthTextfield extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final TextfieldType textfieldType;

  const AuthTextfield({
    super.key,
    required this.controller,
    required this.label,
    required this.textfieldType,
  });

  @override
  State<AuthTextfield> createState() => _AuthTextfieldState();
}

class _AuthTextfieldState extends State<AuthTextfield> {
  bool _passwordVisibility = false;

  @override
  Widget build(BuildContext context) {
    Icon textFieldIcon = Icon(
      widget.textfieldType == TextfieldType.email
          ? Icons.alternate_email_rounded
          : Icons.lock_outline_rounded,
    );

    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Заполните поле";
        }

        return null;
      },
      controller: widget.controller,
      decoration: InputDecoration(
        hintText: widget.label,
        hintStyle: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w300,
          fontSize: 16,
        ),
        prefixIcon: textFieldIcon,
        suffixIcon: widget.textfieldType == TextfieldType.password
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _passwordVisibility = !_passwordVisibility;
                  });
                },
                icon: Icon(
                  !_passwordVisibility
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              )
            : null,
        filled: true,
        fillColor: Color(0xFFE5E4E2),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(color: Color(0xFF007FFF)),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(color: Color(0xFFED1B24)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(color: Color(0xFF007FFF)),
        ),
      ),
      obscureText:
          widget.textfieldType == TextfieldType.password &&
          !_passwordVisibility,
      keyboardType: widget.textfieldType == TextfieldType.email
          ? TextInputType.emailAddress
          : TextInputType.text,
    );
  }
}
