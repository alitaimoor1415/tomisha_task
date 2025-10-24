import 'package:flutter/material.dart';
import '../../../shared_widgets/bottom_wave_clipper.dart';
import 'widgets/job_tab_switcher.dart';
import 'widgets/register_button_appbar.dart';

class JobHomeWeb extends StatefulWidget {
  const JobHomeWeb({super.key});

  @override
  State<JobHomeWeb> createState() => _JobHomeWebState();
}

class _JobHomeWebState extends State<JobHomeWeb> {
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
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(72),
          child: RegisterButtonAppBar(showButton: showAppBarButton),
        ),
        body: LayoutBuilder(builder: (context, constraints) {
          return SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Header Section
                Stack(
                  children: [
                    Positioned.fill(
                      child: ClipPath(
                        clipper: BottomWaveClipper(),
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFFEBF4FF), Color(0xFFE6FFFA)],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: width * 0.08, vertical: 40),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Left section (Text + Button)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Deine Job\nwebsite',
                                style: TextStyle(
                                  fontSize: 48,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2D3748),
                                ),
                              ),
                              const SizedBox(height: 24),
                              ElevatedButton(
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
                                      colors: [
                                        Color(0xFF319795),
                                        Color(0xFF3182CE)
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 50, vertical: 8),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Kostenlos Registrieren',
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          // Right section (illustration)
                          const SizedBox(
                            width: 30,
                          ),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/handshake.png',
                                width: width * 0.2,
                                height: width * 0.2,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 80),

                // Make JobTabSwitcher take full height
                const JobTabSwitcher(),
              ],
            ),
          );
        }));
  }
}
