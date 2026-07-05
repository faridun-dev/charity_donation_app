import 'package:flutter/material.dart';
import 'package:sadaqa_app/core/enums/textfield_type.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';

class AuthTextfield extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final TextfieldType textfieldType;
  final String? Function(String?)? validator;

  const AuthTextfield({
    super.key,
    required this.controller,
    required this.label,
    required this.textfieldType,
    this.validator,
  });

  @override
  State<AuthTextfield> createState() => _AuthTextfieldState();
}

class _AuthTextfieldState extends State<AuthTextfield> {
  bool _obscure = true;

  bool get _isObscured =>
      widget.textfieldType == TextfieldType.password || widget.textfieldType == TextfieldType.confirmPassword;

  IconData get _icon => switch (widget.textfieldType) {
    TextfieldType.name => Icons.person_outline_rounded,
    TextfieldType.email => Icons.alternate_email_rounded,
    TextfieldType.password || TextfieldType.confirmPassword => Icons.lock_outline_rounded,
  };

  String? _defaultValidator(String? value) {
    final l10n = AppLocalizations.of(context);
    if (value == null || value.trim().isEmpty) return l10n.fieldRequired;
    if (widget.textfieldType == TextfieldType.email && !value.contains("@")) return l10n.invalidEmail;
    if (_isObscured && value.length < 6) return l10n.passwordTooShort;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator ?? _defaultValidator,
      obscureText: _isObscured && _obscure,
      keyboardType: widget.textfieldType == TextfieldType.email ? TextInputType.emailAddress : TextInputType.text,
      decoration: InputDecoration(
        labelText: widget.label,
        prefixIcon: Icon(_icon),
        suffixIcon: _isObscured
            ? IconButton(
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined),
              )
            : null,
      ),
    );
  }
}
