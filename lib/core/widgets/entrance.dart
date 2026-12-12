import 'package:material_ui/material_ui.dart';

/// يدخل العنصر بانزلاق وظهور، وكل [order] يتأخر شوي عن اللي قبله.
class Entrance extends StatefulWidget {
  const Entrance({
    super.key,
    required this.order,
    required this.child,
    this.from = const Offset(0, 28),
  });

  final int order;
  final Offset from;
  final Widget child;

  @override
  State<Entrance> createState() => _EntranceState();
}

class _EntranceState extends State<Entrance>
    with SingleTickerProviderStateMixin {
  static const _step = 90;
  static const _length = 550;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: _length + widget.order * _step),
  );

  late final Animation<double> _progress = CurvedAnimation(
    parent: _controller,
    curve: Interval(
      widget.order * _step / (_length + widget.order * _step),
      1,
      curve: Curves.easeOutCubic,
    ),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (!_controller.isCompleted) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _progress,
      child: widget.child,
      builder: (context, child) => Opacity(
        opacity: _progress.value,
        child: Transform.translate(
          offset: widget.from * (1 - _progress.value),
          child: child,
        ),
      ),
    );
  }
}
