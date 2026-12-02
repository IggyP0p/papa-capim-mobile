import 'package:flutter/material.dart';

import '../style/app_theme.dart';
import 'app_icon.dart';

class Navbar extends StatefulWidget {
    const Navbar({super.key});

    @override
    State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
    int _selectedIndex = 0;

    @override
    Widget build(BuildContext context) {
        return Container(
            height: 70,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
                border: Border(
                    top: BorderSide(
                        color: Colors.grey,
                        width: 1,
                        style: BorderStyle.solid,
                    ),
                ),
            ),
            padding: const EdgeInsets.only(
                top: 10,
                bottom: 25,
                left: 30,
                right: 30,
            ),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                    IconButton(
                        icon: AppIcon(asset:'assets/svg/home.svg', size:30),
                        onPressed: () => {
                            Navigator.pushReplacementNamed(context, '/home')
                        },
                    ),
                    IconButton(
                        icon: AppIcon(asset:'assets/svg/search.svg', size:30),
                        onPressed: () => {
                            Navigator.pushReplacementNamed(context, '/search')
                        },
                    ),
                    IconButton(
                        icon: AppIcon(asset:'assets/svg/notify.svg', size:30),
                        onPressed: () => {
                            Navigator.pushReplacementNamed(context, '/notifications')
                        },
                    ),
                    IconButton(
                        icon: AppIcon(asset:'assets/svg/message.svg', size:30),
                        onPressed: () => {
                            Navigator.pushReplacementNamed(context, '/chat')
                        },
                    ),
                ],
            ),
        );
    }
}
