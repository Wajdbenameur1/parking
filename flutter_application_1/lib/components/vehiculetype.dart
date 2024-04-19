import 'package:flutter/material.dart';

class VehicleTypeContainer extends StatelessWidget {
  final String typeName;
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;

  const VehicleTypeContainer({Key? key, 
    required this.typeName,
    required this.imagePath,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 170.0,
            height: 170.0,
            decoration: BoxDecoration(
              color: isSelected ? const Color.fromARGB(255, 196, 187, 105) : const Color.fromRGBO(51, 81, 69, 1),
              borderRadius: BorderRadius.circular(10.0),
              image: DecorationImage(
                image: AssetImage(imagePath),
              ),
            ),
          ),
          Positioned(
            top: 130,
            left: 30, // Adjust this value to position the text horizontally
            child: SizedBox(
              width: 100, // Adjust this value according to your container width
              child: Center(
                child: Text(
                  typeName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
