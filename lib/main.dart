import 'package:flutter/material.dart';

import 'navbar.dart';

import 'app_theme.dart';

void main() {
    runApp(
        MaterialApp(
            home: const Navbar(),
            theme: AppTheme.darkTheme,
        ),
    );
}
