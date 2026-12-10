import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
    const RegisterPage({super.key});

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
                            top: 50,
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
                                    'Criar sua conta',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 24,
                                    ),
                                ),
                                const Text(
                                    'Comece a piar hoje mesmo',
                                    style: TextStyle(
                                        fontSize: 13,
                                    ),
                                ),
                            ],
                        ),
                    ),
                    // Componente Formulario de Cadastro
                    FormularioCadastro(),
                    // Container inferior com redirecionamento para página de login
                    Container(
                        width: double.infinity,
                        height: 15,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 5,
                            children: [
                                const Text(
                                    'Já tem uma conta?',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                    ),
                                ),
                                GestureDetector(
                                    onTap: () {
                                        Navigator.pushReplacementNamed(context, '/login');
                                    },
                                    child: const Text(
                                        'Entrar',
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

class FormularioCadastro extends StatefulWidget {
    const FormularioCadastro({super.key});

    @override
    State<FormularioCadastro> createState() => _FormularioCadastroState();
}

class _FormularioCadastroState extends State<FormularioCadastro> {
    bool marcado = false;

    @override
    Widget build(BuildContext context) {
        return Container(
            width: double.infinity,
            height: 390,
            padding: EdgeInsets.all(20),
            child: Form(
                child: Column(
                    spacing: 10,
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

                                labelText: 'Nome',
                                hintText: 'Como quer ser chamado',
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
                                    horizontal: 16,
                                    vertical: 14,
                                ),
                            ),
                        ),
                        TextFormField(
                            style: const TextStyle(
                                color: Color(0xFFE5EDE5),
                                fontSize: 14,
                            ),
                            cursorColor: const Color(0xFF8FAE96),
                            decoration: InputDecoration(
                                filled: true,
                                fillColor: Color(0xFF18251D),

                                labelText: 'E-mail',
                                hintText: 'seu@email.com',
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
                                    horizontal: 16,
                                    vertical: 14,
                                ),
                            ),
                        ),
                        TextFormField(
                            style: const TextStyle(
                                color: Color(0xFFE5EDE5),
                                fontSize: 14,
                            ),
                            cursorColor: const Color(0xFF8FAE96),
                            decoration: InputDecoration(
                                filled: true,
                                fillColor: Color(0xFF18251D),

                                labelText: 'Nome de usuário',
                                hintText: '@seu_usuario',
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
                                    horizontal: 16,
                                    vertical: 14,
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
                                    horizontal: 16,
                                    vertical: 14,
                                ),
                            ),
                        ),
                        Row(
                            children: [
                                Transform.scale(
                                    scale: 0.7,
                                    child: Checkbox(
                                        value: marcado,
                                        onChanged: (bool? valor) {
                                            setState(() {
                                                marcado = valor!;
                                            });
                                        },
                                    ),
                                ),
                                Text(
                                    'Concordo com os termos de uso\ne Privacidade',
                                    style: TextStyle(
                                        fontSize: 13,
                                    ),
                                ),
                            ],
                        ),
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
                                'Criar Conta',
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
