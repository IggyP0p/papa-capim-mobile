import 'package:flutter/material.dart';

import 'system/routes.dart';
import 'style/app_theme.dart';

void main() {
    runApp(const myApp());
}

class myApp extends StatelessWidget {
    const myApp({super.key});

    @override
    Widget build(BuildContext context) {
        return MaterialApp(
            title: 'Papa Capim',
            theme: AppTheme.darkTheme,
            debugShowCheckedModeBanner: false,
            routes: Routes.routes(),
            initialRoute: '/',
        );
    }
}
