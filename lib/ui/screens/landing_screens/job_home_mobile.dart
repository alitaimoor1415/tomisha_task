import 'package:flutter/material.dart';

import '../../../shared_widgets/bottom_wave_clipper.dart';
import 'widgets/job_tab_switcher.dart';
import 'widgets/register_button_appbar.dart';


class JobHomeMobile extends StatefulWidget {
  const JobHomeMobile({super.key});

  @override
  State<JobHomeMobile> createState() => _JobHomeMobileState();
}

class _JobHomeMobileState extends State<JobHomeMobile> {
  final ScrollController _scrollController = ScrollController();
  bool showAppBarButton = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels > 400 && !showAppBarButton) {
        setState(() => showAppBarButton = true);
      } else if (_scrollController.position.pixels <= 400 && showAppBarButton) {
        setState(() => showAppBarButton = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: RegisterButtonAppBar(showButton: showAppBarButton),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            ClipPath(
              clipper: BottomWaveClipper(),
              child: Container(
                padding: const EdgeInsets.only(top:10, bottom: 35,left: 50,right: 50),
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFEBF4FF), Color(0xFFE6FFFA)],
                    ),
                  ),

                child: Column(
                  children: [
                    Container(
                      height: 150,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle, // makes it round
                      ),
                      padding: const EdgeInsets.all(16), // optional, adds white border spacing
                      child: ClipOval(
                        child: Image.asset(
                          'assets/handshake.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const Text(
                      'Deine Job\nwebsite',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                    width: 300,child:  ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                      ),
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF319795), Color(0xFF3182CE)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                          alignment: Alignment.center,
                          child: const Text(
                            'Kostenlos Registrieren',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),)
                   ,

                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const JobTabSwitcher(),
          ],
        ),
      ),
    );
  }
}
