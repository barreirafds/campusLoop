import 'package:material_ui/material_ui.dart';

import '../../core/campus_theme.dart';
import '../../core/widgets/campus_page.dart';
import '../../core/widgets/info_card.dart';
import '../demo/campus_loop_scope.dart';

/// Lets the student add the sample 10:00–10:25 free slot.
class AddSlotScreen extends StatelessWidget {
  /// Creates the add-slot screen.
  const AddSlotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CampusLoopScope.of(context);
    final textTheme = Theme.of(context).textTheme;
    final slot = controller.sampleSlot;

    return CampusPage(
      title: 'Add a free slot',
      subtitle: 'Choose a short window between classes.',
      onBack: controller.goHome,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InfoCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'DATE',
                    style: textTheme.labelSmall?.copyWith(
                      color: CampusColors.muted,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(slot.dateLabel, style: textTheme.titleLarge),
                  const SizedBox(height: 20),
                  Text(
                    'TIME',
                    style: textTheme.labelSmall?.copyWith(
                      color: CampusColors.muted,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    slot.rangeLabel,
                    style: textTheme.headlineSmall?.copyWith(
                      color: CampusColors.teal,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'A quiet 25-minute break between classes.',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const Spacer(),
            FilledButton(
              key: CampusLoopKeys.saveFreeSlot,
              onPressed: controller.saveFreeSlot,
              child: const Text('Save free slot'),
            ),
          ],
        ),
      ),
    );
  }
}
