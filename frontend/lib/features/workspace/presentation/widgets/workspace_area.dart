import 'package:material_ui/material_ui.dart';
import 'package:robnett_labs/core/themes/app_theme_extension.dart';
import 'package:robnett_labs/features/topology/presentation/screens/topology_canvas.dart';

class WorkspaceArea extends StatelessWidget {
  const WorkspaceArea({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.canvas,
      child: CustomPaint(
        painter: WorkspaceGridPainter(gridColor: context.colors.grid),
        child: TopologyCanvas(),
      ),
    );
  }
}

class WorkspaceGridPainter extends CustomPainter {
  final Color gridColor;

  const WorkspaceGridPainter({required this.gridColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = gridColor
      ..style = PaintingStyle.fill;

    const double spacing = 20;
    const double dotRadius = 0.8;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), dotRadius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant WorkspaceGridPainter oldDelegate) {
    return oldDelegate.gridColor != gridColor;
  }
}
