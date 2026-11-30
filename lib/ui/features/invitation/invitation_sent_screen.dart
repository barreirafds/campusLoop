import 'package:material_ui/material_ui.dart';

import '../../core/campus_theme.dart';
import '../../core/widgets/campus_page.dart';
import '../../core/widgets/info_card.dart';
import '../../core/widgets/status_badge.dart';
import '../demo/campus_loop_scope.dart';

/// Pending invitation after the student sends a coffee invite.
class InvitationSentScreen extends StatelessWidget {
  /// Creates the invitation-sent screen.
  const InvitationSentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CampusLoopScope.of(context);
    final textTheme = Theme.of(context).textTheme;

    return CampusPage(
      title: 'Invitation sent',
      onBack: controller.goHome,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
        children: [
          InfoCard(
            color: CampusColors.pendingFill,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const StatusBadge(
                  label: 'Pending invitation',
                  tone: StatusBadgeTone.pending,
                ),
                const SizedBox(height: 12),
                Text('Waiting for Alex to reply.', style: textTheme.titleLarge),
              ],
            ),
          ),
          const SizedBox(height: 16),
          MeetupSummaryCard(
            title: controller.meetupTitle,
            timeLabel: controller.todayTimeLabel,
            location: controller.meetingPoint,
            locationCaption: 'WHERE',
          ),
          const SizedBox(height: 20),
          Text(
            'Your invite is saved while you wait.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 28),
          const Center(
            child: CircularProgressIndicator(color: CampusColors.accent),
          ),
        ],
      ),
    );
  }
}
