import 'package:flutter/material.dart';

import '../system/routes.dart';
import '../widgets/app_bar.dart';
import '../widgets/nav_bar.dart';
import '../widgets/app_icon.dart';

class HomePage extends StatelessWidget {
    const HomePage({super.key});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: CustomAppBar(),
            body: SingleChildScrollView(       // TODO: Trocar para um ListView.builder depois
                scrollDirection: Axis.vertical,
                child: Column(
                    children: [
                        AbasSuperiores(),
                        Tweet(),
                        Tweet(),
                        Tweet(),
                        Tweet(),
                        Tweet(),
                        Tweet(),
                    ]
                ),
            ),
            bottomNavigationBar: const Navbar(),
        );
    }
}

class AbasSuperiores extends StatefulWidget {
    const AbasSuperiores({super.key});

    @override
    State<AbasSuperiores> createState() => _AbasSuperioresState();
}

class _AbasSuperioresState extends State<AbasSuperiores> {

    int abaSelecionada = 0;

    @override
    Widget build(BuildContext context) {
        return Container(
            width: double.infinity,
            height: 40,
            margin: const EdgeInsets.only(
                left: 5,
                right: 5,
            ),
            decoration: const BoxDecoration(
                border: Border(
                    bottom: BorderSide(
                        color: Color.fromRGBO(128, 128, 128, 0.3),
                        width: 1,
                        style: BorderStyle.solid,
                    ),
                ),
            ),
            child: Row(
                children: [
                    Expanded(
                        flex: 1,
                        child: Container(
                            decoration: BoxDecoration(
                                border: Border(
                                    bottom: BorderSide(
                                        color: abaSelecionada == 0
                                        ? Colors.green
                                        : Color.fromRGBO(128, 128, 128, 0.3),
                                        width: abaSelecionada == 0
                                        ? 2
                                        : 1,
                                        style: BorderStyle.solid,
                                    ),
                                ),
                            ),
                            child: TextButton(
                                onPressed: () {
                                    setState(() {
                                        abaSelecionada = 0;
                                    });
                                },
                                child: Text(
                                    'Para você',
                                    style: TextStyle(
                                        fontWeight: abaSelecionada == 0
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                        color: abaSelecionada == 0
                                        ? Colors.green
                                        : Colors.grey,
                                    ),
                                ),
                            ),
                        ),
                    ),
                    Expanded(
                        flex: 1,
                        child: Container(
                            decoration: BoxDecoration(
                                border: Border(
                                    bottom: BorderSide(
                                        color: abaSelecionada == 1
                                        ? Colors.green
                                        : Color.fromRGBO(128, 128, 128, 0.3),
                                        width: abaSelecionada == 1
                                        ? 2
                                        : 1,
                                        style: BorderStyle.solid,
                                    ),
                                ),
                            ),
                            child: TextButton(
                                onPressed: () {
                                    setState(() {
                                        abaSelecionada = 1;
                                    });
                                },
                                child: Text(
                                    'Seguindo',
                                    style: TextStyle(
                                        fontWeight: abaSelecionada == 1
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                        color: abaSelecionada == 1
                                        ? Colors.green
                                        : Colors.grey,
                                    ),
                                ),
                            ),
                        ),
                    ),
                ],
            ),
        );
    }
}

class Tweet extends StatelessWidget {
    const Tweet({super.key});

    @override
    Widget build(BuildContext context) {
        // Container pai do Tweet, aqui é definido tamanho e estilização
        return Container(
            width: double.infinity,
            decoration: const BoxDecoration(
                border: Border(
                    bottom: BorderSide(
                        color: Color.fromRGBO(128, 128, 128, 0.3),
                        width: 1,
                        style: BorderStyle.solid,
                    ),
                ) ,
            ),
            padding: const EdgeInsets.only(
                top: 10,
                bottom: 10,
                right: 20,
                left: 20,
            ),
            // Coluna organizando conteúdo do Tweet
            child: Column(
                spacing: 5,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                    // Imagem do Perfil e informações como userName, userId e tempo do tweet.
                    Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 10,
                        children: [
                            CircleAvatar(
                                radius: 18,
                                backgroundImage: AssetImage('assets/img/default_user_image.webp'),
                            ),
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                    Text(
                                        'Username',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                        ),
                                    ),
                                    Text(
                                        '@User',
                                        style: TextStyle(
                                            fontSize: 13,
                                        )
                                    ),
                                ],
                            ),
                            Spacer(),
                            Text('2h'),
                        ],
                    ),
                    // Conteiner do Conteúdo do Tweet: Pode ser Texto ou Imagem ou Text e Imagem.
                    // TODO: Colocar um texto, Adicionar opções de ou um ou outro ou os dois.
                    Container(
                        constraints: BoxConstraints(
                            minWidth: double.infinity,
                            maxHeight: 200,
                        ),
                        margin: const EdgeInsets.only(
                            left: 45,
                        ),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                                width: 1,
                            )
                        ),
                        child: Image.asset(
                            'assets/img/papa_capim_logo.jpg',
                            fit: BoxFit.cover,
                        ),
                    ),
                    // Métricas do Tweet, sendo elas, likes, comentários, Views.
                    Container(
                        padding: const EdgeInsets.all(0),
                        margin: const EdgeInsets.only(
                            left: 45,
                        ),
                        child: Row(
                            spacing: 20,
                            children: [
                                InkWell(
                                    onTap: () {},
                                    child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                            AppIcon(asset: 'assets/svg/comment.svg', size: 14),
                                            SizedBox(width: 4),
                                            Text(
                                                '37',
                                                style: TextStyle(
                                                    fontSize: 12,
                                                )
                                            ),
                                        ],
                                    ),
                                ),
                                InkWell(
                                    onTap: () {},
                                    child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                            AppIcon(asset: 'assets/svg/repeat.svg', size: 14),
                                            SizedBox(width: 4),
                                            Text(
                                                '20',
                                                style: TextStyle(
                                                    fontSize: 12,
                                                )
                                            ),
                                        ],
                                    ),
                                ),
                                InkWell(
                                    onTap: () {},
                                    child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                            AppIcon(asset: 'assets/svg/heart.svg', size: 14),
                                            SizedBox(width: 4),
                                            Text(
                                                '10',
                                                style: TextStyle(
                                                    fontSize: 12,
                                                )
                                            ),
                                        ],
                                    ),
                                ),
                                InkWell(
                                    onTap: () {},
                                    child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                            AppIcon(asset: 'assets/svg/views.svg', size: 14),
                                            SizedBox(width: 4),
                                            Text(
                                                '120',
                                                style: TextStyle(
                                                    fontSize: 12,
                                                )
                                            ),
                                        ],
                                    ),
                                ),
                            ],
                        ),
                    ),
                ],
            ),
        );
    }
}
