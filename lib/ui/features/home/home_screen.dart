import 'package:material_ui/material_ui.dart';

import '../../../domain/models.dart';
import '../../core/campus_theme.dart';
import '../../core/widgets/campus_page.dart';
import '../../core/widgets/info_card.dart';
import '../../core/widgets/status_badge.dart';
import '../demo/campus_loop_scope.dart';
import '../demo/view_models/campus_loop_controller.dart';

/// Home screen with today's availability and any upcoming meetup.
class HomeScreen extends StatelessWidget {
  /// Creates the home screen.
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CampusLoopScope.of(context);
    final textTheme = Theme.of(context).textTheme;
    final slot = controller.sampleSlot;

    return CampusPage(
      title: 'Home',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          Text(
            slot.dateLabel,
            style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text('Make time for a classmate.', style: textTheme.headlineSmall),
          const SizedBox(height: 24),
          InfoCard(
            color: CampusColors.lavender,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Today's availability", style: textTheme.titleMedium),
                const SizedBox(height: 8),
                if (!controller.hasFreeSlot) ...[
                  Text('No free slots added yet.', style: textTheme.bodyMedium),
                  const SizedBox(height: 16),
                  FilledButton(
                    key: CampusLoopKeys.addFreeSlot,
                    onPressed: controller.startAddSlot,
                    child: const Text('Add a free slot'),
                  ),
                ] else ...[
                  Text(
                    slot.rangeLabel,
                    style: textTheme.headlineSmall?.copyWith(
                      color: CampusColors.teal,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'A 25-minute window between classes.',
                    style: textTheme.bodyMedium,
                  ),
                  if (controller.invitationStatus == InvitationStatus.none) ...[
                    const SizedBox(height: 16),
                    FilledButton(
                      key: CampusLoopKeys.findClassmate,
                      onPressed: controller.openFindClassmate,
                      child: const Text('Find a classmate'),
                    ),
                  ],
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          InfoCard(child: _UpcomingMeetup(controller: controller)),
        ],
      ),
    );
  }
}

class _UpcomingMeetup extends StatelessWidget {
  const _UpcomingMeetup({required this.controller});

  final CampusLoopController controller;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final status = controller.invitationStatus;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Upcoming meetup', style: textTheme.titleMedium),
        const SizedBox(height: 8),
        if (status == InvitationStatus.none) ...[
          Text('Nothing planned yet.', style: textTheme.bodyLarge),
          const SizedBox(height: 6),
          Text(
            'Add your availability to find a shared break.',
            style: textTheme.bodyMedium,
          ),
        ] else ...[
          GestureDetector(
            onTap: controller.openMeetup,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        controller.meetupTitle,
                        style: textTheme.titleLarge,
                      ),
                    ),
                    StatusBadge(
                      label: status == InvitationStatus.pending
                          ? 'Pending'
                          : 'Confirmed',
                      tone: status == InvitationStatus.pending
                          ? StatusBadgeTone.pending
                          : StatusBadgeTone.confirmed,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(controller.todayTimeLabel, style: textTheme.bodyLarge),
                Text(controller.meetingPoint, style: textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
