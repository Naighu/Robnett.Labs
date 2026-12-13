import 'package:material_ui/material_ui.dart';

class DraggableDeviceWidget extends StatefulWidget {
  final Widget child;
  final ValueChanged<Offset> onMove;

  const DraggableDeviceWidget({
    super.key,
    required this.child,
    required this.onMove,
  });

  @override
  State<DraggableDeviceWidget> createState() => _DraggableDeviceWidgetState();
}

class _DraggableDeviceWidgetState extends State<DraggableDeviceWidget> {
  bool _isDragging = false;

  void _setDragging(bool value) {
    setState(() {
      _isDragging = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: _isDragging
          ? SystemMouseCursors.grabbing
          : SystemMouseCursors.grab,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onPanStart: (_) => _setDragging(true),
        onPanEnd: (_) => _setDragging(false),
        onPanCancel: () => _setDragging(false),
        onPanUpdate: (details) {
          widget.onMove(details.delta);
        },
        child: widget.child,
      ),
    );
  }
}
