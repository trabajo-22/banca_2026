import 'package:banca/utils/button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:banca/utils/app_color.dart';
import 'package:banca/utils/card.dart';
import 'package:banca/utils/input.dart';
import 'package:local_auth/local_auth.dart';

final LocalAuthentication auth = LocalAuthentication();

class InicioLogin extends StatelessWidget {
  const InicioLogin({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double scale = size.width < 400 ? 0.85 : 1;

    return Scaffold(
      body: Stack(
        children: [
          _buildBackground(),
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
              child: Column(
                children: [
                  const SizedBox(height: 5),
                  _buildHelpButton(),
                  Image.asset("assets/logo.png", height: 190 * scale),
                  const SizedBox(height: 8),
                  _buildDividerWithIcon(),
                  const SizedBox(height: 6),
                  Text(
                    "Accede de forma segura a tu cuenta",
                    style: TextStyle(color: Colors.white70, fontSize: 12 * scale),
                  ),
                  const SizedBox(height: 10),
                  _buildLoginCard(context, scale),
                  const SizedBox(height: 7),
                  _buildSecurityFooter(scale),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Fondo con imagen y gradiente
  Widget _buildBackground() {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/edificio.JPG"),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.blue.shade900.withOpacity(0.90),
                const Color.fromARGB(255, 47, 121, 49).withOpacity(0.90),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ],
    );
  }

  /// Botón de ayuda
  Widget _buildHelpButton() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.help_outline, color: Colors.white, size: 16),
        label: const Text("Ayuda", style: TextStyle(color: Colors.white, fontSize: 12)),
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          minimumSize: const Size(0, 30),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          backgroundColor: Colors.white.withOpacity(0.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
            side: BorderSide(color: Colors.white.withOpacity(0.3), width: 1),
          ),
        ),
      ),
    );
  }

  /// Línea divisoria con ícono
  Widget _buildDividerWithIcon() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 35.0),
      child: Row(
        children: [
          Expanded(child: Container(height: 1, color: Colors.white.withOpacity(0.5))),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Icon(Icons.verified_user_outlined, color: Colors.white, size: 22),
          ),
          Expanded(child: Container(height: 1, color: Colors.white.withOpacity(0.5))),
        ],
      ),
    );
  }

  /// Tarjeta de login
  Widget _buildLoginCard(BuildContext context, double scale) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("¡Bienvenido!", style: TextStyle(fontSize: 20 * scale, fontWeight: FontWeight.bold)),
          Text("Inicia sesión en tu cuenta", style: TextStyle(fontSize: 13 * scale, color: Colors.grey)),
          const SizedBox(height: 15),
          CustomInput(hint: "Usuario", icon: Icons.person_outline_rounded, color: AppColors.primaryBlue, scale: scale),
          const SizedBox(height: 10),
          CustomInput(hint: "Contraseña", icon: Icons.lock_outline, color: Colors.green, scale: scale, isPassword: true, showToggle: true),
          const SizedBox(height: 14),
          buildLoginButton(scale, "Iniciar sesión",  CupertinoIcons.arrow_right_circle_fill,
          
           onPressed: () {
            // Aquí iría la lógica de autenticación
          }),
          const SizedBox(height: 15),
          _buildDividerText(scale),
          const SizedBox(height: 10),
          _buildOptionsRow(context, scale),
          const SizedBox(height: 15),
          _buildRegisterCard(context, scale),
          Center(child: _buildProblemsButton(context, scale)),
        ],
      ),
    );
  }

 

  Widget _buildDividerText(double scale) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 35.0),
      child: Row(
        children: [
          Expanded(child: Container(height: 1, color: Colors.grey.withOpacity(0.5))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text("o ingresa con", style: TextStyle(fontSize: 12 * scale)),
          ),
          Expanded(child: Container(height: 1, color: Colors.grey.withOpacity(0.5))),
        ],
      ),
    );
  }

  Widget _buildOptionsRow(BuildContext context, double scale) {
    return Row(
      children: [
        opcion(onTap: ()=>{_authenticate(context)}, Icons.fingerprint, "Huella dactilar", scale, Colors.green),
        opcion(onTap: null, Icons.more_horiz_outlined, "Pin de 6 dígitos", scale, AppColors.primaryBlue),
      ],
    );
  }

  Widget _buildRegisterCard(BuildContext context,double scale) {
    return Row(
      children: [
        card(
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("¡Aún no tienes cuenta?", style: TextStyle(fontSize: 12 * scale)),
              TextButton(
                onPressed: () {
                   Navigator.pushNamed(context, 'register');
                },
                child: Text(
                  "Crear cuenta",
                  style: TextStyle(
                    fontSize: 13 * scale,
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.blue,
                  ),
                ),
              ),
            ],
          ),
          scale,
        ),
      ],
    );
  }

  Widget _buildSecurityFooter(double scale) {
    return Column(
      children: [
        Text("Tu seguridad es nuestra prioridad",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14 * scale, color: Colors.white70, fontWeight: FontWeight.bold)),
        Text("Protegemos tu información con los más altos estándares de seguridad.",
            style: TextStyle(fontSize: 12 * scale, color: Colors.white70)),
        const SizedBox(height: 10),
        Text("Versión 1.0.0", style: TextStyle(color: Colors.white70, fontSize: 11 * scale)),
        const SizedBox(height: 4),
      ],
    );
  }
Widget _buildProblemsButton(BuildContext context, double scale) {
  return TextButton(
    onPressed: () {
      showModalBottomSheet<void>(
        context: context,
        isDismissible: true,
        enableDrag: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(13)),
        ),
        builder: (BuildContext context) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Wrap(
              children: <Widget>[
                const Text(
                  'Opciones',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),

                ListTile(
                  leading: const Icon(CupertinoIcons.person, color: Colors.grey),
                  trailing: const Icon(CupertinoIcons.right_chevron, color: Colors.grey),
                  title: const Text('Recuperar usuario'),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(CupertinoIcons.lock_rotation, color: Colors.grey),
                  trailing: const Icon(CupertinoIcons.right_chevron, color: Colors.grey),
                  title: const Text('Cambiar contraseña'),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(CupertinoIcons.lock_open, color: Colors.grey),
                  trailing: const Icon(CupertinoIcons.right_chevron, color: Colors.grey),
                  title: const Text('Desbloquear cuenta'),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(CupertinoIcons.number, color: Colors.grey),
                  trailing: const Icon(CupertinoIcons.right_chevron, color: Colors.grey),
                  title: const Text('Olvidé mi PIN'),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(CupertinoIcons.square_arrow_right, color: Colors.red),
                  trailing: const Icon(CupertinoIcons.right_chevron, color: Colors.grey),
                  title: const Text('Salir'),
                  onTap: () => Navigator.pop(context),
                ),
              ],
            ),
          );
        },
      );
    },
    child: Text(
      "Problemas al ingresar",
      style: TextStyle(
        fontSize: 13 * scale,
        color: Colors.blue,
        decoration: TextDecoration.underline,
        decorationColor: Colors.blue,
      ),
    ),
  );
}

Future<void> _authenticate(BuildContext context) async {
  try {
    final bool didAuthenticate = await auth.authenticate(
      localizedReason: 'Autentícate con tu huella para continuar',
      biometricOnly: true,
    );

    if (didAuthenticate) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Autenticación exitosa ✅')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Autenticación fallida ❌')),
      );
    }
  } catch (e) {
    print('Error: $e');
    // ScaffoldMessenger.of(context).showSnackBar(
    //   SnackBar(content: Text('Error: $e')),
    // );
  }
}

}
