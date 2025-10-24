import 'package:flutter/material.dart';

class StepRowWidget extends StatelessWidget {
  final int number;
  final String title;
  final String image;
  final bool reverse;

  const StepRowWidget({
    super.key,
    required this.number,
    required this.title,
    required this.image,
    this.reverse = false,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final imageWidget = Image.asset(
      image,
      width: width * 0.2,
      fit: BoxFit.contain,
    );

    final textWidget = Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          '$number.',
          style: TextStyle(
            fontSize: 64,
            fontWeight: FontWeight.bold,
            color: Colors.grey[400],
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            color: Color(0xFF718096),
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: reverse
              ? [
            imageWidget,
            const SizedBox(width: 40),
            textWidget,
          ]
              : [
            textWidget,
            const SizedBox(width: 40),
            imageWidget,
          ],
        ),
        if (number != 3)
          Image.asset(
            'assets/arrow_curve.png',
            width: width < 700 ? width * 0.25 : width * 0.9,
            height: width < 700 ? width * 0.10 : width * 0.20,
            fit: BoxFit.contain,
          ),
      ],
    );
  }
}
