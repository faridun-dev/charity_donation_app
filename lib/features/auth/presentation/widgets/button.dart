import 'package:flutter/material.dart';

class PrimaryButton extends StatefulWidget {
  final void Function()? onPressed;
  final String buttonLabel;

  const PrimaryButton({
    super.key,
    required this.onPressed,
    required this.buttonLabel,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: TextButton.styleFrom(
        elevation: 1.5,
        backgroundColor: Color(0xFF007FFF),
        minimumSize: Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      onPressed: widget.onPressed,
      child: Text(
        widget.buttonLabel,
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
