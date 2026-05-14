import 'package:flutter/material.dart';

Widget opcion(IconData? icon, String text, double scale, Color color, {VoidCallback? onTap}) {
  return Expanded(
    child: GestureDetector(
      onTap: onTap, //  aquí se ejecuta la acción al presionar
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: EdgeInsets.all(10 * scale),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 29 * scale, color: color),
              SizedBox(height: 5),
            ],
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12 * scale),
            ),
          ],
        ),
      ),
    ),
  );
}


Widget card(Widget child, double scale) {
  return Expanded(
    child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
      child: child,
    ),
  );
}
