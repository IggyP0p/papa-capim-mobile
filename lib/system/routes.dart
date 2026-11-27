import 'package:flutter/material.dart';

import '../screens/home.dart';
import '../screens/profile.dart';
import '../screens/search.dart';

class Routes {
    static Map<String, WidgetBuilder> routes() {
        return {
            '/': (BuildContext context) => const HomePage(),
            '/profile': (BuildContext context) => const ProfilePage(),
            '/search': (BuildContext context) => const SearchPage(),
        };
    }
}
