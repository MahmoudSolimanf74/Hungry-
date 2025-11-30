import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Customtextform extends StatefulWidget {
  final String text;
  final bool ispassword;
  final TextEditingController controller;
  final TextInputType? inputType;

  const Customtextform({
    super.key,
    required this.text,
    required this.ispassword,
    required this.controller,
    this.inputType,
  });

  @override
  State<Customtextform> createState() => _CustomtextformState();
}

class _CustomtextformState extends State<Customtextform> {
  late bool _isObscure;

  @override
  void initState() {
    _isObscure = widget.ispassword;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: widget.inputType,
      controller: widget.controller,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(20),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(20),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: const Color.fromARGB(255, 255, 0, 0)),
          borderRadius: BorderRadius.circular(20),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(20),
        ),

        hintText: widget.text,
        filled: true,
        suffixIcon: GestureDetector(
          onTap: () {
            setState(() {
              _isObscure = !_isObscure;
            });
          },
          child: Icon(
            widget.ispassword
                ? _isObscure
                      ? CupertinoIcons.eye
                      : CupertinoIcons.eye_slash
                : null,
          ),
        ),
      ),
      validator: (v) {
        if (v == null || v.isEmpty) {
          return "plz fill ${widget.text}";
        }
        return null;
      },
      obscureText: _isObscure,
    );
  }
}
