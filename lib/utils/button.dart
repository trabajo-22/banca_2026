 import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget buildLoginButton(double scale, String text, IconData icon, {VoidCallback? onPressed}) {
    return Container(
      width: double.infinity,
      height: 50 * scale,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.blue.shade900, Colors.blue]),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(text, style: TextStyle(fontSize: 16 * scale, color: Colors.white)),
            SizedBox(width: 6),
          Icon(icon,color: Colors.white)
          ],
        ),
      ),
    );
  }