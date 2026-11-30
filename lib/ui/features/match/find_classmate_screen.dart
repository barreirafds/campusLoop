import 'package:material_ui/material_ui.dart';

import '../../core/campus_theme.dart';
import '../../core/widgets/campus_page.dart';
import '../../core/widgets/info_card.dart';
import '../demo/campus_loop_scope.dart';

/// Shows Alex as an available classmate for the shared break.
class FindClassmateScreen extends StatelessWidget {
  /// Creates the classmate match screen.
  const FindClassmateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CampusLoopScope.of(context);
    final textTheme = Theme.of(context).textTheme;
    final classmate = controller.classmate;
    final slot = controller.sampleSlot;
    final suggestion = controller.suggestion;

    return CampusPage(
      title: 'Find a classmate',
      onBack: controller.goHome,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          Text('One shared break', style: textTheme.headlineSmall),
          const SizedBox(height: 16),
          InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(classmate.name, style: textTheme.headlineSmall),
                const SizedBox(height: 4),
                Text(classmate.detail, style: textTheme.bodyMedium),
                const SizedBox(height: 12),
                Text(
                  'Free today, ${slot.rangeLabel}',
                  style: textTheme.titleMedium?.copyWith(
                    color: CampusColors.teal,
                  ),
                ),
                const SizedBox(height: 20),
                const Divider(height: 1, color: Color(0xFFE8DEE4)),
                const SizedBox(height: 16),
                Text(
                  'SUGGESTED MEETUP',
                  style: textTheme.labelSmall?.copyWith(
                    color: CampusColors.muted,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${suggestion.activity} · ${suggestion.location}',
                  style: textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                Text(suggestion.description, style: textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(height: 28),
          FilledButton(
            key: CampusLoopKeys.sendInvitation,
            onPressed: controller.sendInvitation,
            child: const Text('Send coffee invitation'),
          ),
          const SizedBox(height: 8),
          TextButton(
            key: CampusLoopKeys.backToHome,
            onPressed: controller.goHome,
            child: const Text('Back to Home'),
          ),
        ],
      ),
    );
  }
}
