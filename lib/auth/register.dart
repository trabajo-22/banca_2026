import 'package:banca/utils/app_color.dart';
import 'package:banca/utils/button.dart';
import 'package:banca/utils/input.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double scale = size.width < 400 ? 0.85 : 1;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
       elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
       
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D47A1), Color(0xFF0D47A1)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Image.asset("assets/logo.png", height: 250 * scale),
              const SizedBox(height: 30),

              /// Card con scroll
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                  ),
                  child: SingleChildScrollView(
                    // scroll para inputs
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 9),
                        Text(
                          "Crear cuenta",
                          style: TextStyle(fontSize: 22 * scale, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "Ingresa tu número de cédula o pasaporte",
                          style: TextStyle(fontSize: 15 * scale, color: Colors.grey),
                        ),
                        const SizedBox(height: 15),
                        CustomInput(
                          hint: "CI./Pasaporte/Ruc",
                          icon: Icons.badge_outlined,
                          color: AppColors.primaryBlue,
                          scale: scale,
                        ),

                        const SizedBox(height: 30),

                        buildLoginButton(
                          scale,
                          "Continuar",
                          CupertinoIcons.arrow_right_circle_fill,
                          onPressed: () {},
                        ),

                        const SizedBox(height: 24),
                        Center(
                          child: TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(
                              "¿Ya tienes cuenta? Iniciar sesión",
                              style: TextStyle(
                                fontSize: 16 * scale,
                                color: Colors.blue,
                                decoration: TextDecoration.underline,
                                decorationColor: Colors.blue,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
