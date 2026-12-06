import 'package:flutter/material.dart';

import '../models/municipal_service.dart';

const _mapNavy = Color(0xFF142F54);
const _mapBlue = Color(0xFF0878B9);

/// Shows sample office zones and an illustrative route from the entrance.
class OfficeDirectionsMap extends StatelessWidget {
  const OfficeDirectionsMap({
    required this.offices,
    required this.selectedOfficeId,
    required this.onOfficeSelected,
    super.key,
  });

  final List<MunicipalOffice> offices;
  final String? selectedOfficeId;
  final ValueChanged<MunicipalOffice> onOfficeSelected;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const tileHeight = 96.0;
        const rowSpacing = 12.0;
        const hallwayWidth = 36.0;
        const padding = 12.0;
        const entranceHeight = 26.0;
        const lobbyHeight = 24.0;
        const lobbyGap = 10.0;
        const entranceGap = 8.0;
        final rows = (offices.length + 1) ~/ 2;
        final gridHeight = rows * tileHeight + (rows - 1) * rowSpacing;
        final mapHeight =
            padding * 2 +
            gridHeight +
            lobbyGap +
            lobbyHeight +
            entranceGap +
            entranceHeight;
        final selectedIndex = offices.indexWhere(
          (office) => office.id == selectedOfficeId,
        );
        final activeIndex = selectedIndex < 0 ? 0 : selectedIndex;
        final tileWidth =
            (constraints.maxWidth - padding * 2 - hallwayWidth) / 2;
        final selectedRow = activeIndex ~/ 2;
        final selectedColumn = activeIndex % 2;
        final centerHallX = padding + tileWidth + hallwayWidth / 2;
        final destinationX = selectedColumn == 0
            ? padding + tileWidth
            : padding + tileWidth + hallwayWidth;
        final destinationY =
            padding + selectedRow * (tileHeight + rowSpacing) + tileHeight / 2;
        final entranceY = mapHeight - padding - entranceHeight / 2;

        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF7FAFC),
            border: Border.all(color: const Color(0xFFD8E1EA)),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: SizedBox(
            height: mapHeight,
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _FloorPlanPainter(
                      centerHallX: centerHallX,
                      destinationX: destinationX,
                      destinationY: destinationY,
                      entranceY: entranceY,
                      hallwayWidth: hallwayWidth,
                      gridBottom: padding + gridHeight,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(padding),
                  child: Column(
                    children: [
                      ...List.generate(rows, (row) {
                        final leftIndex = row * 2;
                        final rightIndex = leftIndex + 1;
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: row == rows - 1 ? 0 : rowSpacing,
                          ),
                          child: SizedBox(
                            height: tileHeight,
                            child: Row(
                              children: [
                                Expanded(child: _roomAt(leftIndex)),
                                SizedBox(width: hallwayWidth),
                                Expanded(
                                  child: rightIndex < offices.length
                                      ? _roomAt(rightIndex)
                                      : const SizedBox.shrink(),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                      const SizedBox(height: lobbyGap),
                      Container(
                        height: lobbyHeight,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.72),
                          border: Border.all(color: const Color(0xFFD8E1EA)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'LOBBY · CENTRAL HALLWAY',
                          style: TextStyle(
                            color: Color(0xFF61758A),
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: entranceGap),
                      Container(
                        height: entranceHeight,
                        alignment: Alignment.center,
                        child: const Chip(
                          visualDensity: VisualDensity.compact,
                          backgroundColor: _mapNavy,
                          avatar: Icon(
                            Icons.door_front_door_outlined,
                            color: Colors.white,
                            size: 15,
                          ),
                          label: Text(
                            'MAIN ENTRANCE',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _roomAt(int index) {
    final office = offices[index];
    return _OfficeRoom(
      key: ValueKey('office-room-${office.id}'),
      office: office,
      selected: office.id == selectedOfficeId,
      onTap: () => onOfficeSelected(office),
    );
  }
}

class _OfficeRoom extends StatelessWidget {
  const _OfficeRoom({
    required this.office,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final MunicipalOffice office;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: office.name,
      child: Material(
        color: selected ? _mapBlue : Colors.white,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(
                color: selected ? _mapNavy : const Color(0xFF385780),
                width: selected ? 2 : 1.2,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _iconForOffice(office.name),
                  color: selected ? Colors.white : _mapBlue,
                  size: 22,
                ),
                const SizedBox(height: 7),
                Text(
                  office.name,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: selected ? Colors.white : _mapNavy,
                    fontSize: 10,
                    height: 1.2,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _iconForOffice(String name) {
    final normalized = name.toLowerCase();
    if (normalized.contains('civil registrar')) {
      return Icons.description_outlined;
    }
    if (normalized.contains('business')) {
      return Icons.business_center_outlined;
    }
    if (normalized.contains('treasurer')) {
      return Icons.account_balance_wallet_outlined;
    }
    if (normalized.contains('assessor')) {
      return Icons.home_work_outlined;
    }
    if (normalized.contains('health')) {
      return Icons.health_and_safety_outlined;
    }
    if (normalized.contains('social welfare')) {
      return Icons.volunteer_activism_outlined;
    }
    if (normalized.contains('engineering')) {
      return Icons.construction_outlined;
    }
    if (normalized.contains('disaster')) {
      return Icons.warning_amber_rounded;
    }
    return Icons.account_balance_outlined;
  }
}

class _FloorPlanPainter extends CustomPainter {
  const _FloorPlanPainter({
    required this.centerHallX,
    required this.destinationX,
    required this.destinationY,
    required this.entranceY,
    required this.hallwayWidth,
    required this.gridBottom,
  });

  final double centerHallX;
  final double destinationX;
  final double destinationY;
  final double entranceY;
  final double hallwayWidth;
  final double gridBottom;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = const Color(0xFFEAF0F5)
      ..strokeWidth = 0.6;
    for (var x = 0.0; x < size.width; x += 18) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (var y = 0.0; y < size.height; y += 18) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final hallwayPaint = Paint()..color = const Color(0xFFEAF4FA);
    canvas.drawRect(
      Rect.fromLTWH(
        centerHallX - hallwayWidth / 2,
        8,
        hallwayWidth,
        gridBottom - 8,
      ),
      hallwayPaint,
    );

    final wallPaint = Paint()
      ..color = _mapNavy
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(6, 6, size.width - 12, size.height - 12),
        const Radius.circular(10),
      ),
      wallPaint,
    );

    final routePaint = Paint()
      ..color = _mapBlue
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final entrance = Offset(size.width / 2, entranceY);
    final route = Path()
      ..moveTo(entrance.dx, entrance.dy)
      ..lineTo(centerHallX, entrance.dy)
      ..lineTo(centerHallX, destinationY)
      ..lineTo(destinationX, destinationY);
    canvas.drawPath(route, routePaint);

    final markerPaint = Paint()..color = _mapBlue;
    canvas.drawCircle(Offset(destinationX, destinationY), 6, markerPaint);
    canvas.drawCircle(
      Offset(destinationX, destinationY),
      2.2,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(_FloorPlanPainter oldDelegate) =>
      centerHallX != oldDelegate.centerHallX ||
      destinationX != oldDelegate.destinationX ||
      destinationY != oldDelegate.destinationY ||
      entranceY != oldDelegate.entranceY ||
      hallwayWidth != oldDelegate.hallwayWidth ||
      gridBottom != oldDelegate.gridBottom;
}
