import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppIcon extends StatelessWidget {
    final String asset;
    final double size;
    final Color color;

    const AppIcon({
        super.key,
        required this.asset,
        this.size = 24,
        this.color = Colors.white,
    });

    @override
    Widget build(BuildContext context) {
        return SvgPicture.asset(
            asset,
            width: size,
            height: size,
            fit: BoxFit.contain,
            colorFilter: ColorFilter.mode(
            color,
            BlendMode.srcIn,
            ),
        );
    }
}
