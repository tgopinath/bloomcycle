import 'package:material_ui/material_ui.dart';

/// Lets voice commands ("scroll down") reach the list that's on screen.
class ScrollRegistry {
  static final active = ValueNotifier<ScrollController?>(null);

  static void scroll(bool down) {
    final c = active.value;
    if (c == null || !c.hasClients) return;
    final pos = c.position;
    final target = (pos.pixels + (down ? 1 : -1) * pos.viewportDimension * 0.7).clamp(pos.minScrollExtent, pos.maxScrollExtent);
    c.animateTo(target, duration: const Duration(milliseconds: 350), curve: Curves.easeOut);
  }
}

/// A ScrollController that registers itself while its screen is visible.
class TrackedScrollController extends ScrollController {
  TrackedScrollController() {
    ScrollRegistry.active.value = this;
  }
  void activate() => ScrollRegistry.active.value = this;
  @override
  void dispose() {
    if (ScrollRegistry.active.value == this) ScrollRegistry.active.value = null;
    super.dispose();
  }
}
