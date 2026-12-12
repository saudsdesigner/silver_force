import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/widgets/drag_scroll_behavior.dart';

void showPhotoViewer(BuildContext context, List<String> images, int initial) {
  showDialog<void>(
    context: context,
    builder: (_) => _PhotoViewer(images: images, initial: initial),
  );
}

class _PhotoViewer extends StatefulWidget {
  const _PhotoViewer({required this.images, required this.initial});

  final List<String> images;
  final int initial;

  @override
  State<_PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<_PhotoViewer> {
  late final PageController _pages = PageController(
    initialPage: widget.initial,
  );
  late int _current = widget.initial;

  void _goTo(int page) {
    _pages.animateToPage(
      page,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final last = widget.images.length - 1;

    return Dialog.fullscreen(
      backgroundColor: const Color(0xF2000000),
      child: Stack(
        children: [
          ScrollConfiguration(
            behavior: const DragScrollBehavior(),
            child: PageView.builder(
              controller: _pages,
              itemCount: widget.images.length,
              onPageChanged: (page) => setState(() => _current = page),
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.all(24),
                child: Image.asset(widget.images[index]),
              ),
            ),
          ),
          PositionedDirectional(
            top: 12,
            end: 12,
            child: IconButton.filledTonal(
              tooltip: AppStrings.close,
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close),
            ),
          ),
          Positioned(
            bottom: 12,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton.filledTonal(
                  tooltip: AppStrings.previous,
                  onPressed: _current == 0 ? null : () => _goTo(_current - 1),
                  icon: const Icon(Icons.chevron_left),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Text(
                    '${_current + 1} / ${widget.images.length}',
                    textDirection: TextDirection.ltr,
                  ),
                ),
                IconButton.filledTonal(
                  tooltip: AppStrings.next,
                  onPressed: _current == last
                      ? null
                      : () => _goTo(_current + 1),
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
