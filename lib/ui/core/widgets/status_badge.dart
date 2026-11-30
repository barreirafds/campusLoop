import 'package:material_ui/material_ui.dart';

import '../campus_theme.dart';

/// Small status chip used on invitation and meetup cards.
class StatusBadge extends StatelessWidget {
  /// Creates a status badge.
  const StatusBadge({
    super.key,
    required this.label,
    this.tone = StatusBadgeTone.neutral,
  });

  /// Chip text.
  final String label;

  /// Colour treatment.
  final StatusBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final Color background;
    final Color foreground;
    switch (tone) {
      case StatusBadgeTone.pending:
        background = CampusColors.pendingFill;
        foreground = CampusColors.pendingText;
      case StatusBadgeTone.confirmed:
        background = CampusColors.teal.withValues(alpha: 0.12);
        foreground = CampusColors.teal;
      case StatusBadgeTone.neutral:
        background = const Color(0xFFEEE8EC);
        foreground = CampusColors.muted;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall
            ?.copyWith(color: foreground, letterSpacing: 0.8, fontSize: 10),
      ),
    );
  }
}

/// Visual tone for [StatusBadge].
enum StatusBadgeTone {
  /// Default grey chip.
  neutral,

  /// Yellow pending invitation.
  pending,

  /// Green confirmed meetup.
  confirmed,
}
