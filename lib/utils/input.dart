import 'package:flutter/material.dart';

class CustomInput extends StatefulWidget {
  final String hint;
  final IconData icon;
  final Color color;
  final double scale;
  final bool isPassword;
  final bool showToggle;
  final TextInputType keyboardType; // 👈 nuevo parámetro

  const CustomInput({
    Key? key,
    required this.hint,
    required this.icon,
    required this.color,
    required this.scale,
    this.isPassword = false,
    this.showToggle = false,
    this.keyboardType = TextInputType.text, // 👈 por defecto texto
  }) : super(key: key);

  @override
  State<CustomInput> createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> {
  late bool obscure;

  @override
  void initState() {
    super.initState();
    obscure = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscure,
      keyboardType: widget.keyboardType, // 👈 aquí se aplica
      style: TextStyle(fontSize: 16 * widget.scale),
      decoration: InputDecoration(
        isDense: true,
        prefixIcon: Icon(widget.icon, color: widget.color, size: 20 * widget.scale),
        labelText: widget.hint,
        labelStyle: TextStyle(
          fontSize: 16 * widget.scale,
          color: Colors.grey[700],
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: widget.color, width: 1.5),
        ),
        suffixIcon: widget.showToggle
            ? IconButton(
                icon: Icon(
                  obscure ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey,
                ),
                onPressed: () => setState(() => obscure = !obscure),
              )
            : null,
      ),
    );
  }
}
