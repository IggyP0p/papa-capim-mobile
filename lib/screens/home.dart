import 'package:flutter/material.dart';

import '../system/routes.dart';
import '../widgets/nav_bar.dart';

class HomePage extends StatelessWidget {
    const HomePage({super.key});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                title: const Text('Home'),
                automaticallyImplyLeading: false,
            ),
            body: Center(
                child: Counter(),
            ),
            bottomNavigationBar: const Navbar(),
        );
    }
}


class Counter extends StatefulWidget {
    Counter({super.key});

    State<Counter> createState() => CounterState();
}

class CounterState extends State<Counter> {
    int contador = 1;

    @override
    Widget build(BuildContext context){
        return Column(
            children: [
                Text('Contagem: ${contador}'),
                ElevatedButton(
                    onPressed: adding,
                    child: const Text('Add'),
                ),
            ],
        );
    }

    void adding(){
        setState(() {
            contador++;
        });
    }
}
