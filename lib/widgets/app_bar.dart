import 'package:flutter/material.dart';

import 'app_icon.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
    const CustomAppBar({super.key});

    @override
    Size get preferredSize => const Size.fromHeight(kToolbarHeight);

    @override
    Widget build(BuildContext context){
        return Container(
            height: 60,
            width: double.infinity,
            alignment: Alignment.center,
            /*decoration: const BoxDecoration(
                border: Border(
                    bottom: BorderSide(
                        color: Colors.white,
                        width: 1,
                        style: BorderStyle.solid,
                    ),
                ),
                ),*/
            padding: const EdgeInsets.only(
                top: 8,
                bottom: 8,
                left: 5,
                right: 5,
            ),
            margin: const EdgeInsets.only(
              top: 25,
              bottom: 0,
              left: 0,
              right: 0,
            ),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                    IconButton(
                        icon: AppIcon(asset:'assets/svg/menu.svg', size:30),
                        onPressed: () => {
                            Navigator.pushReplacementNamed(context, '/')
                        },
                    ),
                    Image.asset(
                        'assets/img/papa_capim_logo_noOutline.png',
                        width: 150,
                        height: 150,
                        fit: BoxFit.cover,
                    ),
                    IconButton(
                        icon: AppIcon(asset:'assets/svg/cpu-ai.svg', size:30),
                        onPressed: () => {
                            Navigator.pushReplacementNamed(context, '/')
                        },
                    ),
                ],
            ),
        );
    }
}
