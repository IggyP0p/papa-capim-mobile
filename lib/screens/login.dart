import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
    const LoginPage({super.key});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            body: Column(
                children: [
                    // Area superior com imagem do papa-capim e textos iniciais em destaque
                    Container(
                        width: double.infinity,
                        height: 150,
                        margin: EdgeInsets.only(
                            top: 80,
                        ),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                                Container(
                                    constraints: BoxConstraints(
                                        minWidth: double.infinity,
                                        maxHeight: 80,
                                    ),
                                    child: Image.asset(
                                        'assets/img/papa_capim_logo_noOutline.png',
                                        fit: BoxFit.cover,
                                    ),
                                ),
                                const Text(
                                    'Entrar no Papa-Capim',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 24,
                                    ),
                                ),
                                const Text(
                                    'Veja o que está acontecendo agora',
                                    style: TextStyle(
                                        fontSize: 13,
                                    ),
                                ),
                            ],
                        ),
                    ),
                    FormularioLogin(),
                    Container(
                        width: double.infinity,
                        height: 100,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 5,
                            children: [
                                const Text(
                                    'Não tem uma conta?',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                    ),
                                ),
                                GestureDetector(
                                    onTap: () {
                                        Navigator.pushReplacementNamed(context, '/cadastro');
                                    },
                                    child: const Text(
                                        'Cadastre-se',
                                        style: TextStyle(
                                            color: Colors.green,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                        ),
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


class FormularioLogin extends StatelessWidget {
    const FormularioLogin({super.key});

    @override
    Widget build(BuildContext context) {
        return Container(
            width: double.infinity,
            height: 290,
            padding: EdgeInsets.all(20),
            child: Form(
                child: Column(
                    spacing: 15,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                        TextFormField(
                            style: const TextStyle(
                                color: Color(0xFFE5EDE5),
                                fontSize: 14,
                            ),
                            cursorColor: const Color(0xFF8FAE96),
                            decoration: InputDecoration(
                                filled: true,
                                fillColor: Color(0xFF18251D),

                                labelText: 'Usuario',
                                hintText: 'Digite seu usuario',
                                labelStyle: const TextStyle(
                                    color: Color(0xFFE5EDE5),
                                    fontSize: 14,
                                ),

                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: const BorderSide(
                                        color: Color(0xFFE5EDE5),
                                        width: 0.5,
                                    ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: const BorderSide(
                                        color: Color(0xFF34483A),
                                        width: 1.0,
                                    ),
                                ),

                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 18,
                                ),
                            ),
                        ),
                        TextFormField(
                            obscureText: true,
                            style: const TextStyle(
                                color: Color(0xFFE5EDE5),
                                fontSize: 14,
                            ),
                            cursorColor: const Color(0xFF8FAE96),
                            decoration: InputDecoration(
                                filled: true,
                                fillColor: Color(0xFF18251D),

                                labelText: 'Senha',
                                hintText: 'Digite sua senha',
                                labelStyle: const TextStyle(
                                    color: Color(0xFFE5EDE5),
                                    fontSize: 14,
                                ),

                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                ),
                                enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: const BorderSide(
                                        color: Color(0xFF34483A),
                                        width: 1.0,
                                    ),
                                ),

                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 18,
                                ),
                            ),
                        ),
                        GestureDetector(
                            onTap: () {},
                            child: const Text(
                                'Esqueceu a senha?',
                                style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                ),
                            ),
                        ),
                        SizedBox(height: 1),
                        ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF70C98B),
                                foregroundColor: Colors.black,

                                minimumSize: const Size(double.infinity, 40),

                                elevation: 0,

                                shape: const StadiumBorder(),
                            ),
                            child: const Text(
                                'Entrar',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                ),
                            ),
                        ),
                    ],
                ),
            )
        );
    }
}
