import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_assets.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/features/home/widgets/photo_viewer.dart';

class SetupGallery extends StatelessWidget {
  const SetupGallery({super.key, required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    final columnCount = wide ? 3 : 2;

    return SizedBox(
      height: wide ? 820 : 760,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          for (var column = 0; column < columnCount; column++)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.md,
                children: [
                  for (
                    var index = column, row = 0;
                    index < AppAssets.gallery.length;
                    index += columnCount, row++
                  )
                    Expanded(
                      flex: (column + row).isEven ? 4 : 3,
                      child: _Tile(index: index),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Tile extends StatefulWidget {
  const _Tile({required this.index});

  final int index;

  @override
  State<_Tile> createState() => _TileState();
}

class _TileState extends State<_Tile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    const duration = Duration(milliseconds: 350);

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedScale(
            scale: _hovered ? 1.09 : 1,
            duration: duration,
            curve: Curves.easeOut,
            child: Image.asset(
              AppAssets.gallery[widget.index],
              fit: BoxFit.cover,
            ),
          ),
          AnimatedOpacity(
            opacity: _hovered ? 1 : 0,
            duration: duration,
            child: const ColoredBox(
              color: Color(0x55000000),
              child: Icon(Icons.zoom_out_map, size: 30),
            ),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () =>
                  showPhotoViewer(context, AppAssets.gallery, widget.index),
              onHover: (value) => setState(() => _hovered = value),
            ),
          ),
        ],
      ),
    );
  }
}
