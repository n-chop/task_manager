import 'package:flutter/material.dart';

class MascotImage extends StatelessWidget {
  const MascotImage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Center(
        child: Icon(
          Icons.pets,
          size: 120,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}