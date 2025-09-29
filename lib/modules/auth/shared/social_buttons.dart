import 'package:flutter/material.dart';

class SocialButtonsRow extends StatelessWidget {
  const SocialButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Facebook
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.facebook,
            color: Colors.blue,
          ),
          iconSize: 40,
        ),

        const SizedBox(width: 20),

        // Google (using G_translate as placeholder for Google)
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.g_translate,
            color: Colors.green,
          ),
          iconSize: 40,
        ),

        const SizedBox(width: 20),

        // Apple
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.apple,
            color: Colors.black,
          ),
          iconSize: 40,
        ),
      ],
    );
  }
}
