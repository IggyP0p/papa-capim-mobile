import 'dart:convert';
import 'package:flutter/services.dart';

import '../widgets/tweet.dart';

Future<List<Tweet>> carregarTweets() async {
    final response = await rootBundle.loadString('assets/placeholders/placeholder.json'); //TODO: Alterar depois para api real

    final List<dynamic> data = jsonDecode(response);

    return data.map((json) => Tweet.fromJson(json)).toList();
}
