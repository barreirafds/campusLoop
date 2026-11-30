import 'package:material_ui/material_ui.dart';

import '../campus_theme.dart';

/// Rounded content card used across Home, match, and meetup screens.
class InfoCard extends StatelessWidget {
  /// Creates a content card.
  const InfoCard({
    super.key,
    required this.child,
    this.color = Colors.white,
    this.onTap,
    this.padding = const EdgeInsets.all(20),
  });

  /// Card body.
  final Widget child;

  /// Fill colour.
  final Color color;

  /// Optional tap handler.
  final VoidCallback? onTap;

  /// Inner padding.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final content = Padding(padding: padding, child: child);
    return Material(
      color: color,
      elevation: 0,
      borderRadius: BorderRadius.circular(20),
      child: onTap == null
          ? content
          : InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(20),
              child: content,
            ),
    );
  }
}

/// Shared coffee-meetup summary used after an invitation is sent.
class MeetupSummaryCard extends StatelessWidget {
  /// Creates a meetup summary.
  const MeetupSummaryCard({
    super.key,
    required this.title,
    required this.timeLabel,
    required this.location,
    this.locationCaption = 'MEETING POINT',
    this.badge,
    this.locationUpdated = false,
  });

  /// Meetup title, for example `Coffee with Alex`.
  final String title;

  /// Time line, for example `Today, 10:00–10:25`.
  final String timeLabel;

  /// Meeting point.
  final String location;

  /// Small label above [location].
  final String locationCaption;

  /// Optional status chip in the top-right.
  final Widget? badge;

  /// Whether the meeting point has been updated.
  final bool locationUpdated;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return InfoCard(
      color: const Color(0xFFFFF7EA),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(title, style: textTheme.titleLarge)),
              ?badge,
            ],
          ),
          const SizedBox(height: 8),
          Text(
            timeLabel,
            style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          Text(
            locationCaption,
            style: textTheme.labelSmall?.copyWith(color: CampusColors.muted),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(
                Icons.place_outlined,
                size: 18,
                color: CampusColors.brand,
              ),
              const SizedBox(width: 6),
              Expanded(child: Text(location, style: textTheme.titleMedium)),
              if (locationUpdated) const StatusChip(),
            ],
          ),
        ],
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  const StatusChip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: CampusColors.accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'Updated',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: CampusColors.accent,
          letterSpacing: 0.4,
          fontSize: 10,
        ),
      ),
    );
  }
}
