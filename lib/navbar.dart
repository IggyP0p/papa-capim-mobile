import 'package:flutter/material.dart';

import 'custom_app_bar.dart';
import 'pagina_home.dart';
import 'pagina_profile.dart';
import 'pagina_search.dart';

class Navbar extends StatefulWidget {
    const Navbar({super.key});

    @override
    State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {

    int _selectedIndex = 0;

    final List<Widget> _pages = const [
        Homepage(),
        Profilepage(),
        Searchpage(),
    ];

    @override
    Widget build(BuildContext context){
        return Scaffold(
            appBar: const CustomAppBar(),
            body: _pages[_selectedIndex],

            bottomNavigationBar: BottomNavigationBar(
                currentIndex: _selectedIndex,

                onTap: (index) {
                    setState(() {
                        _selectedIndex = index;
                    });
                },

                items: const [
                    BottomNavigationBarItem(
                        icon: Icon(Icons.home),
                        label: 'Home',
                    ),
                    BottomNavigationBarItem(
                        icon: Icon(Icons.favorite),
                        label: 'Favorite',
                    ),
                    BottomNavigationBarItem(
                        icon: Icon(Icons.person),
                        label: 'Perfil',
                    ),
                ],
            ),
        );
    }
}
