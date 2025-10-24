import 'package:flutter/material.dart';

import '../widgets/step_item.dart';
import '../widgets/step_item_web.dart';

class ArbeitgeberTab extends StatelessWidget {
  const ArbeitgeberTab({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    bool isMobile = width < 700;

    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 80),
            const Text(
              'Drei einfache Schritte\nzu deinem neuen Job',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w600,
                color: Color(0xFF4A5568),
              ),
            ),
            SizedBox(height: isMobile ? 0 : 60),
            isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const StepItem(
                          number: 1,
                          title: 'Erstellen dein Lebenslauf',
                          image: 'assets/step6.png'),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Image.asset(
                          'assets/arrow_curve.png',
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.width * 0.2,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const StepItem(
                        number: 2,
                        title: 'Erstellen dein Lebenslauf',
                        image: 'assets/step2.png',
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Image.asset(
                          'assets/arrow_curve.png',
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.width * 0.2,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const StepItem(
                          number: 3,
                          title: 'Mit nur einem Klick bewerben',
                          image: 'assets/step3.png'),
                    ],
                  )
                : const Column(
                    children: [
                      StepRowWidget(
                        number: 1,
                        title: 'Erstellen dein Lebenslauf',
                        image: 'assets/step6.png',
                        reverse: false,
                      ),
                      StepRowWidget(
                        number: 2,
                        title: 'Erstellen dein Lebenslauf',
                        image: 'assets/step1.png',
                        reverse: true,
                      ),
                      StepRowWidget(
                        number: 3,
                        title: 'Mit nur einem Klick bewerben',
                        image: 'assets/step3.png',
                        reverse: false,
                      ),
                    ],
                  ),
            SizedBox(height: isMobile ? 0 : 100),
          ],
        ),
      ),
    );
  }
}
