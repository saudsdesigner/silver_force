import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:silver_force/features/catalog/models/product.dart';

/// يحدد مكان أيقونة السلة عشان يطير المنتج لها.
class CartAnchor extends StatefulWidget {
  const CartAnchor({super.key, required this.child});

  final Widget child;

  static BuildContext? _current;

  @override
  State<CartAnchor> createState() => _CartAnchorState();
}

class _CartAnchorState extends State<CartAnchor> {
  @override
  void initState() {
    super.initState();
    CartAnchor._current = context;
  }

  @override
  void dispose() {
    if (CartAnchor._current == context) CartAnchor._current = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

Offset? _centerOf(BuildContext? context) {
  if (context == null || !context.mounted) return null;
  final box = context.findRenderObject();
  if (box is! RenderBox || !box.hasSize) return null;
  return box.localToGlobal(box.size.center(Offset.zero));
}

/// صورة المنتج تطير من الزر اللي انضغط إلى السلة.
void flyToCart(BuildContext from, Product product) {
  if (MediaQuery.disableAnimationsOf(from)) return;
  final start = _centerOf(from);
  final end = _centerOf(CartAnchor._current);
  if (start == null || end == null) return;

  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => FlyingProduct(
      product: product,
      start: start,
      end: end,
      onDone: () {
        entry
          ..remove()
          ..dispose();
      },
    ),
  );
  Overlay.of(from, rootOverlay: true).insert(entry);
}

class FlyingProduct extends StatefulWidget {
  const FlyingProduct({
    super.key,
    required this.product,
    required this.start,
    required this.end,
    required this.onDone,
  });

  final Product product;
  final Offset start;
  final Offset end;
  final VoidCallback onDone;

  @override
  State<FlyingProduct> createState() => _FlyingProductState();
}

class _FlyingProductState extends State<FlyingProduct>
    with SingleTickerProviderStateMixin {
  static const _size = 76.0;

  late final AnimationController _flight = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 850),
  );

  @override
  void initState() {
    super.initState();
    _flight.forward().whenComplete(widget.onDone);
  }

  @override
  void dispose() {
    _flight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // قوس يطلع فوق قبل ما ينزل على السلة.
    final top = Offset(
      (widget.start.dx + widget.end.dx) / 2,
      math.max(_size / 2, math.min(widget.start.dy, widget.end.dy) - 160),
    );

    return AnimatedBuilder(
      animation: _flight,
      builder: (context, child) {
        final t = Curves.easeInOutCubic.transform(_flight.value);
        final point = Offset.lerp(
          Offset.lerp(widget.start, top, t),
          Offset.lerp(top, widget.end, t),
          t,
        )!;
        return Positioned(
          left: point.dx - _size / 2,
          top: point.dy - _size / 2,
          child: Transform.rotate(
            angle: t * 6.28,
            child: Transform.scale(scale: 1 - t * 0.7, child: child),
          ),
        );
      },
      child: IgnorePointer(
        child: Container(
          width: _size,
          height: _size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: widget.product.accent, width: 3),
            boxShadow: [
              BoxShadow(
                color: widget.product.accent.withValues(alpha: 0.7),
                blurRadius: 28,
              ),
            ],
            image: DecorationImage(
              image: AssetImage(widget.product.image),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
