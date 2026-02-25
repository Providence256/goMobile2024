import 'package:flutter/widgets.dart';
import 'package:go_mobile/common/widgets/curved_edge.dart';

class CurvedEdgetWidget extends StatelessWidget {
  const CurvedEdgetWidget({super.key, this.child});
  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return ClipPath(clipper: CustomCurvedEdges(), child: child);
  }
}
