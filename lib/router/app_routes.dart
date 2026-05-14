import 'package:banca/auth/inicio_login.dart';
import 'package:banca/auth/register.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const String initialRoute = 'login';

  static Map<String, WidgetBuilder> getAppRoutes() {
    return {
      'login': (BuildContext context) => const InicioLogin(),
      'register': (BuildContext context) => const Register(),
    };
  }
}
