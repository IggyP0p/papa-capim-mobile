import 'package:flutter/material.dart';

import '../screens/home.dart';
import '../screens/profile.dart';
import '../screens/search.dart';
import '../screens/notifications.dart';
import '../screens/chat.dart';

class Routes {

    /*
    const routeHome = '/';
    const routeSearch = '/search';
    const routeNotifications = '/notifications';
    const routeChat = '/Chat';
    */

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
    /*
    onGenerateRoute: (settings) {
        final Widget page;

        if (settings.name == routeHome) {
            page = const HomePage();
        } else if (settings.name == routeSearch) {
            page = const SearchPage();
        } else if (settings.name == routeNotifications) {
            page = const NotificationsPage();
        } else if (settings.name == routeChat) {
            page = const ChatPage();
        } else {
            throw Exception('Unknown route: ${settings.name}');
        }

        return MaterialPageRoute<void>(
            builder: (context) {
                return page;
            },
            settings: settings,
        );
    };
    */

}
