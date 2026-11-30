import 'package:material_ui/material_ui.dart';

import '../../core/campus_theme.dart';
import '../../core/widgets/campus_page.dart';
import '../../core/widgets/info_card.dart';
import '../demo/campus_loop_scope.dart';

/// Safety stop after Alex changes the meeting point.
class MeetupUpdateScreen extends StatelessWidget {
  /// Creates the meetup update screen.
  const MeetupUpdateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CampusLoopScope.of(context);
    final textTheme = Theme.of(context).textTheme;
    final slot = controller.sampleSlot;

    return CampusPage(
      title: 'Meetup update',
      onBack: controller.reviewUpdatedDetails,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InfoCard(
              color: CampusColors.lavender,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Alex changed the meeting point',
                    style: textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Your meetup is still at ${slot.startTime}.',
                    style: textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Stop somewhere safe before you review the updated details.',
                    style: textTheme.bodyMedium?.copyWith(fontSize: 15),
                  ),
                  if (controller.audioUpdatesEnabled) ...[
                    const SizedBox(height: 14),
                    Text(
                      'A spoken update was played (simulated).',
                      style: textTheme.bodyMedium?.copyWith(
                        color: CampusColors.brand,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Spacer(),
            FilledButton(
              key: CampusLoopKeys.reviewDetails,
              onPressed: controller.reviewUpdatedDetails,
              child: const Text("I've stopped · Review details"),
            ),
          ],
        ),
      ),
    );
  }
}
