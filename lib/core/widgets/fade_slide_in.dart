import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../design/app_motion.dart' show AppMotion;

class FadeSlideIn extends HookWidget {
  final Widget child;
  final int index;
  final double offset;

  const FadeSlideIn({
    super.key,
    required this.child,
    this.index = 0,
    this.offset = 16,
  });

  @override
  Widget build(BuildContext context) {
    final controller = useAnimationController(duration: AppMotion.slow);

    useEffect(() {
      final delay = Future.delayed(Duration(milliseconds: 60 * index), () {
        if (context.mounted) controller.forward();
      });
      delay.ignore();
      return null;
    }, const []);

    final curved = CurvedAnimation(
      parent: controller,
      curve: AppMotion.emphasized,
    );

    return AnimatedBuilder(
      animation: curved,
      builder: (context, child) => Opacity(
        opacity: curved.value,
        child: Transform.translate(
          offset: Offset(0, offset * (1 - curved.value)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
