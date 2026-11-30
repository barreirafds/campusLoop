import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../campus_theme.dart';

/// Standard Campus Loop screen: purple header, scrolling body, optional footer.
class CampusPage extends StatelessWidget {
  /// Creates a branded page.
  const CampusPage({
    super.key,
    required this.title,
    required this.body,
    this.subtitle,
    this.onBack,
    this.footer,
  });

  /// Large title in the purple header.
  final String title;

  /// Optional supporting line under [title].
  final String? subtitle;

  /// Page content below the header.
  final Widget body;

  /// When set, a back control is shown in the header.
  final VoidCallback? onBack;

  /// Optional student actions pinned at the bottom of the screen.
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: CampusColors.canvas,
        body: Column(
          children: [
            _Header(title: title, subtitle: subtitle, onBack: onBack),
            Expanded(
              child: ColoredBox(color: CampusColors.canvas, child: body),
            ),
            if (footer != null) SafeArea(top: false, child: footer!),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.title, this.subtitle, this.onBack});

  final String title;
  final String? subtitle;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: CampusColors.brand,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (onBack != null)
                    IconButton(
                      onPressed: onBack,
                      tooltip: 'Back',
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 32,
                        minHeight: 32,
                      ),
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  if (onBack != null) const SizedBox(width: 4),
                  Text(
                    'CAMPUS LOOP',
                    style: Theme.of(context).textTheme.labelSmall
                        ?.copyWith(color: Colors.white.withValues(alpha: 0.85)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(title, style: Theme.of(context).textTheme.headlineMedium),
              if (subtitle != null) ...[
                const SizedBox(height: 8),
                Text(
                  subtitle!,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: Colors.white.withValues(alpha: 0.82)),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
