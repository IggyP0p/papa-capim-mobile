import 'package:flutter/material.dart';

// Páginas de login, cadastro
import '../screens/login.dart';
import '../screens/cadastro.dart';
import '../screens/recuperar_conta.dart';
// Principais páginas do aplicativo
import '../screens/home.dart';
import '../screens/search.dart';
import '../screens/notifications.dart';
import '../screens/chat.dart';
// Páginas secundaŕias

class Routes {

    static Map<String, WidgetBuilder> routes() {
        return {
            // Auth
            '/login': (BuildContext context) => const LoginPage(),
            '/cadastro': (BuildContext context) => const RegisterPage(),
            // Principais areas de navegação
            '/': (BuildContext context) => const HomePage(),
            '/search': (BuildContext context) => const SearchPage(),
            '/notifications': (BuildContext context) => const NotificationsPage(),
            '/chat': (BuildContext context) => const ChatPage(),
        };
    }
}
