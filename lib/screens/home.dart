import 'package:flutter/material.dart';

import '../api/tweets.dart';
import '../system/routes.dart';
import '../widgets/app_bar.dart';
import '../widgets/nav_bar.dart';
import '../widgets/tweet.dart';
import '../widgets/drawer.dart';

class HomePage extends StatelessWidget {
    const HomePage({super.key});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: CustomAppBar(),
            drawer: CustomDrawer(),
            body: Column(
                children: [
                    AbasSuperiores(),
                    Expanded(
                        // Carregando os tweets de um json através do FutureBuilder
                        child: FutureBuilder<List<Tweet>>(
                            future: carregarTweets(),

                            builder: (context, snapshot) {
                                // Se caso estiver carregando
                                if (snapshot.connectionState == ConnectionState.waiting) {
                                    return const Center(
                                        child: CircularProgressIndicator(),
                                    );
                                }
                                // Caso dê algum erro
                                if (snapshot.hasError) {
                                    print('Erro: ${snapshot.error}');
                                    print('StackTrace: ${snapshot.stackTrace}');

                                    return const Center(
                                        child: Text('Erro ao carregar'),
                                    );
                                }

                                final tweets = snapshot.data ?? [];

                                return ListView.builder(
                                    itemCount: tweets.length,

                                    itemBuilder: (context, index) {
                                        final tweet = tweets[index];

                                        return Tweet(
                                            userName: tweet.userName,
                                            userId: tweet.userId,
                                            description: tweet.description,
                                            imageUrl: tweet.imageUrl,
                                            comments_number: tweet.comments_number,
                                            retweets_number: tweet.retweets_number,
                                            likes_number: tweet.likes_number,
                                            views_number: tweet.views_number,
                                        );
                                    },
                                );
                            },
                        ),
                    ),
                ],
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
