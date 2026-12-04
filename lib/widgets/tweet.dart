import 'package:flutter/material.dart';

import 'app_icon.dart';

class Tweet extends StatelessWidget {

    // informação principal
    final String userName;
    final String userId;
    final String? description;
    final String? imageUrl;
    // metricas do tweet
    final String comments_number;
    final String retweets_number;
    final String likes_number;
    final String views_number;

    const Tweet({
        super.key,
        required this.userId,
        required this.userName,
        this.description,
        this.imageUrl,
        this.comments_number = '0',
        this.retweets_number = '0',
        this.likes_number = '0',
        this.views_number = '0',
    });

    // TODO: Alterar o factory para a resposta da API de Just
    factory Tweet.fromJson(Map<String, dynamic> json) {
        return Tweet(
            userId: json['id'],
            userName: json['username'],
            description: json['description'],
            imageUrl: json['imageUrl'],
            comments_number: json['comments'] ?? '0',
            retweets_number: json['retweets'] ?? '0',
            likes_number: json['likes'] ?? '0',
            views_number: json['views'] ?? '0',
        );
    }

    // Para consertar números muito grandes nas métricas
    String formatValues(String numero) {

        //1000000000 -> 1.0 bi; 10000000000 -> 10.0 bi -> 100000000000 -> 100.0 bi
        if (numero.length > 9) {
            return '${numero.substring(0, numero.length - 8)}.${numero.substring(numero.length - 8, numero.length - 7)}bi';
        }

        //1000000 -> 1.0 mi; 10000000 -> 10.0 mi -> 100000000 -> 100.0 mi
        if (numero.length > 6) {
            return '${numero.substring(0, numero.length - 5)}.${numero.substring(numero.length - 5, numero.length - 4)}mi';
        }

        // 1000 -> 1.0 mil; 10000 -> 10.0 mil; 100000 -> 100.0 mil
        if (numero.length > 3) {
            return '${numero.substring(0, numero.length - 3)}.${numero.substring(numero.length - 3, numero.length - 2)}mil';
        }

        return numero;
    }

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
                left: 10,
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
                                backgroundImage: AssetImage('assets/img/default_user_image.webp'), // TODO: Alterar imagem para do perfil do usuario
                            ),
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                    Text(
                                        '${userName}',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                        ),
                                    ),
                                    Text(
                                        '@${userId}',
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
                    description != null
                        ?   Container(
                                constraints: BoxConstraints(
                                    minWidth: double.infinity,
                                ),
                                margin: const EdgeInsets.only(
                                    left: 45,
                                ),
                                child: Text(
                                    '${description}',
                                    textAlign: TextAlign.justify,
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.white,
                                    ),
                                ),
                            )
                        : const SizedBox.shrink(),
                    imageUrl != null
                        ?   Container(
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
                                    '${imageUrl}',
                                    fit: BoxFit.cover,
                                ),
                            )
                        : const SizedBox.shrink(),
                    // Métricas do Tweet, sendo elas, likes, comentários, Views.
                    Container(
                        padding: const EdgeInsets.all(0),
                        margin: const EdgeInsets.only(
                            left: 45,
                        ),
                        child: Row(
                            children: [
                                InkWell(
                                    onTap: () {},
                                    child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                            AppIcon(asset: 'assets/svg/comment.svg', size: 14),
                                            SizedBox(width: 4),
                                            Text(
                                                '${formatValues(comments_number)}',
                                                style: TextStyle(
                                                    fontSize: 12,
                                                )
                                            ),
                                        ],
                                    ),
                                ),
                                Spacer(),
                                InkWell(
                                    onTap: () {},
                                    child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                            AppIcon(asset: 'assets/svg/repeat.svg', size: 14),
                                            SizedBox(width: 4),
                                            Text(
                                                '${formatValues(retweets_number)}',
                                                style: TextStyle(
                                                    fontSize: 12,
                                                )
                                            ),
                                        ],
                                    ),
                                ),
                                Spacer(),
                                InkWell(
                                    onTap: () {},
                                    child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                            AppIcon(asset: 'assets/svg/heart.svg', size: 14),
                                            SizedBox(width: 4),
                                            Text(
                                                '${formatValues(likes_number)}',
                                                style: TextStyle(
                                                    fontSize: 12,
                                                )
                                            ),
                                        ],
                                    ),
                                ),
                                Spacer(),
                                InkWell(
                                    onTap: () {},
                                    child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                            AppIcon(asset: 'assets/svg/views.svg', size: 14),
                                            SizedBox(width: 4),
                                            Text(
                                                '${formatValues(views_number)}',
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
