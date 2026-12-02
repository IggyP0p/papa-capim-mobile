import 'package:flutter/material.dart';

import '../screens/home.dart';
import '../screens/profile.dart';
import '../screens/search.dart';
import '../screens/notifications.dart';
import '../screens/chat.dart';

class Routes {
    static Map<String, WidgetBuilder> routes() {
        return {
            // Principais areas de navegação
            '/': (BuildContext context) => const HomePage(),
            '/home': (BuildContext context) => const HomePage(),
            '/search': (BuildContext context) => const SearchPage(),
            '/notifications': (BuildContext context) => const NotificationsPage(),
            '/chat': (BuildContext context) => const ChatPage(),
        };
    }

}
