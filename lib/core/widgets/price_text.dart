import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/widgets/riyal_symbol.dart';

class PriceText extends StatelessWidget {
  const PriceText(this.amount, {super.key, required this.style});

  final int amount;

  /// لازم يحدد [TextStyle.fontSize] و [TextStyle.color].
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final digits = amount.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => ',',
    );

    return Semantics(
      label: '$digits ${AppStrings.currencyName}',
      excludeSemantics: true,
      child: Text.rich(
        TextSpan(
          children: [
            WidgetSpan(
              alignment: PlaceholderAlignment.aboveBaseline,
              baseline: TextBaseline.alphabetic,
              child: RiyalSymbol(
                height: style.fontSize! * 0.76,
                color: style.color!,
              ),
            ),
            TextSpan(text: ' $digits'),
          ],
        ),
        style: style,
        textDirection: TextDirection.ltr,
      ),
    );
  }
}
