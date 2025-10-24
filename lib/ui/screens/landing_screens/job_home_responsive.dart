import 'package:flutter/material.dart';

import '../../../helpers/responsive_builder.dart';
import 'job_home_mobile.dart';
import 'job_home_web.dart';

class JobHomeResponsive extends StatelessWidget {
  const JobHomeResponsive({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveBuilder(
      mobile: JobHomeMobile(),
      web: JobHomeWeb(),
    );
  }
}
