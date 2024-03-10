import 'package:flutter/material.dart';

class SquareTile extends StatelessWidget {
  final String imagePath;

  const SquareTile({
    Key? key,
    required this.imagePath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.12,
      height: MediaQuery.of(context).size.width * 0.12, // Set height to maintain aspect ratio
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(30, 53, 47, 1)),
      ),
      child: Image.asset(
        imagePath,
        fit: BoxFit.contain, // Ensure the image fits inside the container
      ),
    );
  }
}
