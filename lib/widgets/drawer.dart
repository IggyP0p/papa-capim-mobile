import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
    const CustomDrawer({super.key});

    @override
    Widget build(BuildContext context) {
        return Drawer(
            width: 230,
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.zero,
            ),
            child: ListView(
                padding: EdgeInsets.zero,
                children: [
                    Container(
                        width: 200,
                        height: 175,
                        padding: EdgeInsets.only(
                            top: 40,
                            bottom: 0,
                            left: 20,
                            right: 0,
                        ),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                CircleAvatar(
                                    radius: 28,
                                    backgroundImage: AssetImage('assets/img/default_user_image.webp'),
                                ),
                                Spacer(),
                                const Text(
                                    'Nome do Usuário',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                    ),
                                ),
                                const Text(
                                    '@usuario',
                                    style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 13,
                                    ),
                                ),
                                Spacer(),
                                Row(
                                    spacing: 10,
                                    children: [
                                        Row(
                                            spacing: 3,
                                            children: [
                                                Text(
                                                    '0',
                                                    style: TextStyle(
                                                        fontWeight: FontWeight.bold,
                                                        color: Colors.white,
                                                        fontSize: 13,
                                                    ),
                                                ),
                                                const Text(
                                                    'Seguindo',
                                                    style: TextStyle(
                                                        color: Colors.grey,
                                                        fontSize: 13,
                                                    ),
                                                ),
                                            ],
                                        ),
                                        Row(
                                            spacing: 3,
                                            children: [
                                                Text(
                                                    '0',
                                                    style: TextStyle(
                                                        fontWeight: FontWeight.bold,
                                                        color: Colors.white,
                                                        fontSize: 13,
                                                    ),
                                                ),
                                                const Text(
                                                    'Seguidores',
                                                    style: TextStyle(
                                                        color: Colors.grey,
                                                        fontSize: 13,
                                                    ),
                                                ),
                                            ],
                                        ),
                                    ],
                                ),
                            ],
                        ),
                    ),
                    Divider(
                        color: Color.fromRGBO(127, 127,127, 0.3),
                        indent: 10,
                        endIndent: 10,
                    ),
                    ListTile(
                        leading: Icon(Icons.person_outline, size: 20),
                        //hoverColor: Colors.white.withOpacity(1),
                        title: const Text(
                            'Perfil',
                            style: TextStyle(
                                fontSize: 13,
                            ),
                        ),
                        visualDensity: VisualDensity(vertical: -2),
                        onTap: () {},
                    ),
                    ListTile(
                        leading: Icon(Icons.bookmark_outline, size:20),
                        title: const Text(
                            'Salvos',
                            style: TextStyle(
                                fontSize: 13,
                            ),
                        ),
                        visualDensity: VisualDensity(vertical: -2),
                        onTap: () {},
                    ),
                    ListTile(
                        leading: Icon(Icons.subject, size:20),
                        title: const Text(
                            'Listas',
                            style: TextStyle(
                                fontSize: 13,
                            ),
                        ),
                        visualDensity: VisualDensity(vertical: -2),
                        onTap: () {},
                    ),
                    ListTile(
                        leading: Icon(Icons.library_books_outlined, size: 20),
                        title: const Text(
                            'Tópicos',
                            style: TextStyle(
                                fontSize: 13,
                            ),
                        ),
                        visualDensity: VisualDensity(vertical: -2),
                        onTap: () {},
                    ),
                    ListTile(
                        leading: Icon(Icons.settings_outlined, size: 20),
                        title: const Text(
                            'Configurações de privacidade',
                            style: TextStyle(
                                fontSize: 13,
                            ),
                        ),
                        visualDensity: VisualDensity(vertical: -2),
                        onTap: () {},
                    ),
                    ListTile(
                        leading: Icon(Icons.help_outline, size: 20),
                        title: const Text(
                            'Ajuda',
                            style: TextStyle(
                                fontSize: 13,
                            ),
                        ),
                        visualDensity: VisualDensity(vertical: -2),
                        onTap: () {},
                    ),
                    Divider(
                        color: Color.fromRGBO(127, 127,127, 0.3),
                        indent: 10,
                        endIndent: 10,
                    ),
                    ListTile(
                        leading: Icon(Icons.logout, size: 20),
                        title: const Text(
                            'Sair',
                            style: TextStyle(
                                fontSize: 13,
                            ),
                        ),
                        visualDensity: VisualDensity(vertical: -2),
                        onTap: () {
                            Navigator.pop(context);
                        },
                    ),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                            Image.asset(
                                'assets/img/papa_capim_logo_noOutline.png',
                                width: 55,
                                height: 55,
                                fit: BoxFit.cover,
                            ),
                            const Text(
                                'Papa-capim v1.0.0',
                                style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.white,
                                ),
                            ),
                        ],
                    ),
                ],
            ),
        );
    }
}
