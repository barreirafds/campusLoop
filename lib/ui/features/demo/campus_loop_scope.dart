import 'package:material_ui/material_ui.dart';

import 'view_models/campus_loop_controller.dart';

/// Provides the [CampusLoopController] to descendant widgets.
class CampusLoopScope extends InheritedNotifier<CampusLoopController> {
  /// Creates a scope for [controller].
  const CampusLoopScope({
    super.key,
    required CampusLoopController controller,
    required super.child,
  }) : super(notifier: controller);

  /// The controller from the nearest [CampusLoopScope].
  static CampusLoopController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CampusLoopScope>();
    assert(scope != null, 'CampusLoopScope not found in the widget tree.');
    return scope!.notifier!;
  }
}
