import 'dart:math';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class BathtubCurveWidget extends StatelessWidget {
  const BathtubCurveWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: CustomPaint(
            painter: _BathtubPainter(),
            size: const Size(double.infinity, 200),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _zoneLabel('初期故障期', 'DFR', Colors.orange),
            _zoneLabel('偶発故障期', 'CFR', AppTheme.success),
            _zoneLabel('摩耗故障期', 'IFR', AppTheme.danger),
          ],
        ),
      ],
    );
  }

  Widget _zoneLabel(String name, String abbr, Color color) {
    return Column(
      children: [
        Container(width: 32, height: 4, color: color),
        const SizedBox(height: 4),
        Text(name, style: const TextStyle(fontSize: 11)),
        Text(abbr,
            style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _BathtubPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final padTop = h * 0.1;
    final padBot = h * 0.85;

    // 背景ゾーン色
    final zonePaint = Paint()..style = PaintingStyle.fill;

    // 初期故障期（左1/3）
    zonePaint.color = Colors.orange.withAlpha(30);
    canvas.drawRect(Rect.fromLTRB(0, 0, w / 3, h), zonePaint);

    // 偶発故障期（中1/3）
    zonePaint.color = Colors.green.withAlpha(25);
    canvas.drawRect(Rect.fromLTRB(w / 3, 0, 2 * w / 3, h), zonePaint);

    // 摩耗故障期（右1/3）
    zonePaint.color = Colors.red.withAlpha(25);
    canvas.drawRect(Rect.fromLTRB(2 * w / 3, 0, w, h), zonePaint);

    // バスタブ曲線を描画
    final curvePaint = Paint()
      ..color = AppTheme.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final points = _bathtubPoints(w, h, padTop, padBot);
    path.moveTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    canvas.drawPath(path, curvePaint);

    // 区切り線
    final divPaint = Paint()
      ..color = Colors.grey[400]!
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    final dashPainter = _DashLinePainter(divPaint);
    dashPainter.drawVerticalDash(canvas, w / 3, 0, h);
    dashPainter.drawVerticalDash(canvas, 2 * w / 3, 0, h);

    // ラベル
    final tp = TextPainter(textDirection: TextDirection.ltr);
    _drawLabel(canvas, tp, '故障率 λ(t)', Offset(8, padTop - 16), 11);
    _drawLabel(canvas, tp, '時間 t →', Offset(w - 60, h - 16), 11);
  }

  List<Offset> _bathtubPoints(double w, double h, double top, double bot) {
    final points = <Offset>[];
    for (int i = 0; i <= 300; i++) {
      final t = i / 300.0;
      double y;
      if (t < 1 / 3) {
        // 初期：指数的減少
        final u = t / (1 / 3);
        y = bot - (bot - top * 2.5) * (1 - exp(-4 * u));
      } else if (t < 2 / 3) {
        // 偶発：ほぼ一定
        final mid = bot - (bot - top * 2.5) * (1 - exp(-4.0));
        y = mid + sin((t - 1 / 3) * 6 * 3.14159) * 2;
      } else {
        // 摩耗：指数的増加
        final u = (t - 2 / 3) / (1 / 3);
        final baseline =
            bot - (bot - top * 2.5) * (1 - exp(-4.0));
        y = baseline - (bot - baseline) * (exp(3 * u) - 1) / (exp(3) - 1);
      }
      points.add(Offset(t * w, y));
    }
    return points;
  }

  void _drawLabel(
      Canvas canvas, TextPainter tp, String text, Offset offset, double size) {
    tp.text = TextSpan(
      text: text,
      style: TextStyle(fontSize: size, color: Colors.grey[600]),
    );
    tp.layout();
    tp.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DashLinePainter {
  final Paint paint;
  _DashLinePainter(this.paint);

  void drawVerticalDash(Canvas canvas, double x, double startY, double endY) {
    const dashHeight = 5.0;
    const dashSpace = 4.0;
    double y = startY;
    while (y < endY) {
      canvas.drawLine(Offset(x, y), Offset(x, y + dashHeight), paint);
      y += dashHeight + dashSpace;
    }
  }
}
