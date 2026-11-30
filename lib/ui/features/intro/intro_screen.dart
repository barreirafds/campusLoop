import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../core/campus_theme.dart';
import '../demo/campus_loop_scope.dart';

/// First-launch introduction for Campus Loop.
class IntroScreen extends StatelessWidget {
  /// Creates the introduction screen.
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CampusLoopScope.of(context);
    final textTheme = Theme.of(context).textTheme;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            ColoredBox(
              color: CampusColors.brand,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CAMPUS LOOP',
                        style: textTheme.labelSmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Text(
                        'Better breaks.\nReal connections.',
                        style: textTheme.displaySmall,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Turn a free moment into a coffee with a classmate at Fontys.',
                        style: textTheme.bodyLarge?.copyWith(
                          color: CampusColors.introHighlight,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: ColoredBox(
                color: Colors.white,
                child: Column(
                  children: [
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
                        children: [
                          Text(
                            'A shared break starts here',
                            style: textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 20),
                          const _IntroStep(
                            number: '01',
                            title: 'Add your availability',
                            detail: 'Set a short window between classes.',
                          ),
                          const SizedBox(height: 16),
                          const _IntroStep(
                            number: '02',
                            title: 'Find a classmate',
                            detail: 'Discover someone with a shared break.',
                          ),
                          const SizedBox(height: 16),
                          const _IntroStep(
                            number: '03',
                            title: 'Meet and check in',
                            detail: 'Arrive and check in with an NFC scan.',
                          ),
                        ],
                      ),
                    ),
                    SafeArea(
                      top: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                        child: Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                key: CampusLoopKeys.getStarted,
                                onPressed: controller.getStarted,
                                child: const Text('Get started'),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Made for moments between classes.',
                              style: textTheme.bodyMedium?.copyWith(
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IntroStep extends StatelessWidget {
  const _IntroStep({
    required this.number,
    required this.title,
    required this.detail,
  });

  final String number;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: CampusColors.lavender,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            number,
            style: textTheme.labelSmall?.copyWith(
              color: CampusColors.brand,
              letterSpacing: 0.4,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: textTheme.titleMedium),
              const SizedBox(height: 2),
              Text(detail, style: textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}
