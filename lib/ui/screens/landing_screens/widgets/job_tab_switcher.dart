import 'package:flutter/material.dart';
import '../tabs/arbeitgeber_tab.dart';
import '../tabs/arbeitnehmer_tab.dart';
import '../tabs/temporarbiiro_tab.dart';
class JobTabSwitcher extends StatefulWidget {
  const JobTabSwitcher({super.key});

  @override
  State<JobTabSwitcher> createState() => _JobTabSwitcherState();
}

class _JobTabSwitcherState extends State<JobTabSwitcher>
    with SingleTickerProviderStateMixin {
  late TabController _controller;
  final tabs = const ['Arbeitnehmer', 'Arbeitgeber', 'Temporärbüro'];
  @override
  void initState() {
    super.initState();
    _controller = TabController(length: tabs.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Container(
          height: 50,
          width: isMobile?450:500,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFDDE2E4)),
          ),
          child: TabBar(
            controller: _controller,
            isScrollable: isMobile,
            indicator: ShapeDecoration(
              color: const Color(0xFF81E6D9),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            labelColor: Colors.white,
            unselectedLabelColor: const Color(0xFF319795),
            dividerColor: Colors.transparent,
            labelStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
            tabs: tabs
                .map((text) => Container(
              width: isMobile ? 150 : 200,
              alignment: Alignment.center,
              child: Text(text, textAlign: TextAlign.center),
            ))
                .toList(),
          ),
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            return SizedBox(
              height: constraints.maxHeight == double.infinity
                  ? isMobile?MediaQuery.of(context).size.height * 1.5:MediaQuery.of(context).size.height * 1.9
                  : constraints.maxHeight,
              child: TabBarView(
                controller: _controller,
                children:  const [
                  ArbeitnehmerTab(),
                   ArbeitgeberTab(),
                   TemporarbiiroTab(),
                ],
              ),
            );
          },
        ),

      ],
    );
  }
}



