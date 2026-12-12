import 'package:material_ui/material_ui.dart';

class RevealOnScroll extends StatefulWidget {
  const RevealOnScroll({super.key, required this.child});

  final Widget child;

  @override
  State<RevealOnScroll> createState() => _RevealOnScrollState();
}

class _RevealOnScrollState extends State<RevealOnScroll> {
  ScrollPosition? _position;
  bool _visible = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) _visible = true;

    _position?.removeListener(_scheduleCheck);
    _position = Scrollable.maybeOf(context)?.position;
    if (!_visible) {
      _position?.addListener(_scheduleCheck);
      _scheduleCheck();
    }
  }

  // نقيس بعد رسم الإطار، لأن المواقع وقت التمرير تكون من الإطار السابق.
  void _scheduleCheck() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (!mounted || _visible) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;

    final screenHeight = MediaQuery.sizeOf(context).height;
    if (box.localToGlobal(Offset.zero).dy < screenHeight * 0.9) {
      _position?.removeListener(_scheduleCheck);
      setState(() => _visible = true);
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_scheduleCheck);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const duration = Duration(milliseconds: 700);
    return AnimatedSlide(
      offset: _visible ? Offset.zero : const Offset(0, 0.06),
      duration: duration,
      curve: Curves.easeOutCubic,
      child: AnimatedOpacity(
        opacity: _visible ? 1 : 0,
        duration: duration,
        child: widget.child,
      ),
    );
  }
}
