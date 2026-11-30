import 'package:material_ui/material_ui.dart';

import '../../core/campus_theme.dart';
import '../../core/widgets/campus_page.dart';
import '../../core/widgets/info_card.dart';
import '../../core/widgets/status_badge.dart';
import '../demo/campus_loop_scope.dart';

/// Confirmed meetup with optional audio updates and check-in.
class MeetupDetailsScreen extends StatelessWidget {
  /// Creates the meetup details screen.
  const MeetupDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CampusLoopScope.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locationUpdated =
        controller.meetingPointChanged && controller.hasReviewedUpdate;

    return CampusPage(
      title: 'Meetup details',
      subtitle: 'Stay nearby until your break.',
      onBack: controller.goHome,
      footer: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
        child: Column(
          children: [
            FilledButton(
              key: CampusLoopKeys.imWalking,
              onPressed: controller.isWalking ? null : controller.startWalking,
              child: Text(
                controller.isWalking ? "You're walking" : "I'm walking",
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              key: CampusLoopKeys.checkIn,
              onPressed: controller.openCheckIn,
              child: const Text('Check in'),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
        children: [
          MeetupSummaryCard(
            title: controller.meetupTitle,
            timeLabel: controller.todayTimeLabel,
            location: controller.meetingPoint,
            locationUpdated: locationUpdated,
            badge: const StatusBadge(
              label: 'Confirmed',
              tone: StatusBadgeTone.confirmed,
            ),
          ),
          const SizedBox(height: 16),
          InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Audio updates for this trip',
                        style: textTheme.titleMedium,
                      ),
                    ),
                    Switch(
                      key: CampusLoopKeys.audioUpdates,
                      value: controller.audioUpdatesEnabled,
                      onChanged: controller.setAudioUpdatesEnabled,
                    ),
                  ],
                ),
                if (controller.audioUpdatesEnabled) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Spoken updates are simulated in this build.',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
