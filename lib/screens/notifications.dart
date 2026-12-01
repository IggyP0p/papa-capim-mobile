import 'package:flutter/material.dart';

import '../system/routes.dart';
import '../widgets/nav_bar.dart';

class NotificationsPage extends StatelessWidget {
    const NotificationsPage({super.key});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title: const Text('Notifications')),
            body: Center(
                child: ElevatedButton(
                    onPressed: () {
                        Navigator.pushNamed(context, '/home');
                    },
                    child: const Text('Ir para home'),
                ),
            ),
            bottomNavigationBar: const Navbar(),
        );
    }
}
