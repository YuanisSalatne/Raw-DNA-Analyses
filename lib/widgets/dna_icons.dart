import 'package:flutter/material.dart';

/// Custom inline SVG-style icons for Raw DNA Health.
/// Uses CustomPainter for crisp, resolution-independent rendering.
class DnaIcons {
  DnaIcons._();

  /// DNA double helix icon
  static Widget helix({double size = 24, Color? color}) {
    return _IconWrapper(
      size: size,
      painter: _HelixPainter(color: color),
    );
  }

  /// Upload / file arrow-up
  static Widget upload({double size = 24, Color? color}) {
    return _IconWrapper(
      size: size,
      painter: _UploadPainter(color: color),
    );
  }

  /// Microscope / analyze
  static Widget analyze({double size = 24, Color? color}) {
    return _IconWrapper(
      size: size,
      painter: _AnalyzePainter(color: color),
    );
  }

  /// Report / clipboard
  static Widget report({double size = 24, Color? color}) {
    return _IconWrapper(
      size: size,
      painter: _ReportPainter(color: color),
    );
  }

  /// Shield / privacy
  static Widget shield({double size = 24, Color? color}) {
    return _IconWrapper(
      size: size,
      painter: _ShieldPainter(color: color),
    );
  }

  /// Browser / client-side
  static Widget browser({double size = 24, Color? color}) {
    return _IconWrapper(
      size: size,
      painter: _BrowserPainter(color: color),
    );
  }

  /// Chart bar / metrics
  static Widget metrics({double size = 24, Color? color}) {
    return _IconWrapper(
      size: size,
      painter: _MetricsPainter(color: color),
    );
  }

  /// Filter funnel
  static Widget filter({double size = 24, Color? color}) {
    return _IconWrapper(
      size: size,
      painter: _FilterPainter(color: color),
    );
  }
}

class _IconWrapper extends StatelessWidget {
  final double size;
  final CustomPainter painter;

  const _IconWrapper({required this.size, required this.painter});

  @override
  Widget build(BuildContext context) {
    final iconColor = (painter as _BasePainter).color ??
        IconTheme.of(context).color ??
        Theme.of(context).colorScheme.primary;
    return CustomPaint(
      size: Size(size, size),
      painter: (painter as _BasePainter).withColor(iconColor),
    );
  }
}

abstract class _BasePainter extends CustomPainter {
  final Color? color;
  _BasePainter({this.color});
  _BasePainter withColor(Color c);

  @override
  bool shouldRepaint(covariant _BasePainter oldDelegate) =>
      color != oldDelegate.color;

  Paint get strokePaint => Paint()
    ..color = color ?? const Color(0xFF1A365D)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.5
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;
}

class _HelixPainter extends _BasePainter {
  _HelixPainter({super.color});
  @override
  _HelixPainter withColor(Color c) => _HelixPainter(color: c);

  @override
  void paint(Canvas canvas, Size size) {
    final p = strokePaint;
    final w = size.width;
    final h = size.height;
    // Left strand
    final path1 = Path()
      ..moveTo(w * 0.3, h * 0.1)
      ..cubicTo(w * 0.1, h * 0.3, w * 0.5, h * 0.35, w * 0.3, h * 0.5)
      ..cubicTo(w * 0.1, h * 0.65, w * 0.5, h * 0.7, w * 0.3, h * 0.9);
    // Right strand
    final path2 = Path()
      ..moveTo(w * 0.7, h * 0.1)
      ..cubicTo(w * 0.9, h * 0.3, w * 0.5, h * 0.35, w * 0.7, h * 0.5)
      ..cubicTo(w * 0.9, h * 0.65, w * 0.5, h * 0.7, w * 0.7, h * 0.9);
    canvas.drawPath(path1, p);
    canvas.drawPath(path2, p);
    // Rungs
    for (final y in [0.25, 0.42, 0.58, 0.75]) {
      canvas.drawLine(
        Offset(w * 0.35, h * y),
        Offset(w * 0.65, h * y),
        p..strokeWidth = 1.2,
      );
    }
  }
}

class _UploadPainter extends _BasePainter {
  _UploadPainter({super.color});
  @override
  _UploadPainter withColor(Color c) => _UploadPainter(color: c);

  @override
  void paint(Canvas canvas, Size size) {
    final p = strokePaint;
    final w = size.width;
    final h = size.height;
    // Arrow up
    canvas.drawLine(Offset(w * 0.5, h * 0.2), Offset(w * 0.5, h * 0.65), p);
    canvas.drawLine(Offset(w * 0.3, h * 0.38), Offset(w * 0.5, h * 0.2), p);
    canvas.drawLine(Offset(w * 0.7, h * 0.38), Offset(w * 0.5, h * 0.2), p);
    // Tray
    final tray = Path()
      ..moveTo(w * 0.15, h * 0.65)
      ..lineTo(w * 0.15, h * 0.85)
      ..lineTo(w * 0.85, h * 0.85)
      ..lineTo(w * 0.85, h * 0.65);
    canvas.drawPath(tray, p);
  }
}

class _AnalyzePainter extends _BasePainter {
  _AnalyzePainter({super.color});
  @override
  _AnalyzePainter withColor(Color c) => _AnalyzePainter(color: c);

  @override
  void paint(Canvas canvas, Size size) {
    final p = strokePaint;
    final w = size.width;
    final h = size.height;
    // Magnifying glass
    canvas.drawCircle(Offset(w * 0.42, h * 0.42), w * 0.22, p);
    canvas.drawLine(Offset(w * 0.58, h * 0.58), Offset(w * 0.82, h * 0.82), p..strokeWidth = 2.0);
    // Pulse inside
    final pulse = Path()
      ..moveTo(w * 0.25, h * 0.42)
      ..lineTo(w * 0.35, h * 0.42)
      ..lineTo(w * 0.4, h * 0.28)
      ..lineTo(w * 0.46, h * 0.55)
      ..lineTo(w * 0.52, h * 0.38)
      ..lineTo(w * 0.58, h * 0.42);
    canvas.drawPath(pulse, p..strokeWidth = 1.3);
  }
}

class _ReportPainter extends _BasePainter {
  _ReportPainter({super.color});
  @override
  _ReportPainter withColor(Color c) => _ReportPainter(color: c);

  @override
  void paint(Canvas canvas, Size size) {
    final p = strokePaint;
    final w = size.width;
    final h = size.height;
    // Clipboard frame
    final frame = RRect.fromLTRBR(
        w * 0.18, h * 0.15, w * 0.82, h * 0.9, const Radius.circular(3));
    canvas.drawRRect(frame, p);
    // Clip top
    canvas.drawRRect(
      RRect.fromLTRBR(
          w * 0.35, h * 0.08, w * 0.65, h * 0.22, const Radius.circular(2)),
      p,
    );
    // Lines
    for (var i = 0; i < 3; i++) {
      final y = h * (0.38 + i * 0.15);
      canvas.drawLine(Offset(w * 0.3, y), Offset(w * 0.7, y), p..strokeWidth = 1.2);
    }
  }
}

class _ShieldPainter extends _BasePainter {
  _ShieldPainter({super.color});
  @override
  _ShieldPainter withColor(Color c) => _ShieldPainter(color: c);

  @override
  void paint(Canvas canvas, Size size) {
    final p = strokePaint;
    final w = size.width;
    final h = size.height;
    final shield = Path()
      ..moveTo(w * 0.5, h * 0.1)
      ..lineTo(w * 0.85, h * 0.25)
      ..lineTo(w * 0.85, h * 0.55)
      ..quadraticBezierTo(w * 0.85, h * 0.8, w * 0.5, h * 0.92)
      ..quadraticBezierTo(w * 0.15, h * 0.8, w * 0.15, h * 0.55)
      ..lineTo(w * 0.15, h * 0.25)
      ..close();
    canvas.drawPath(shield, p);
    // Checkmark
    canvas.drawLine(Offset(w * 0.35, h * 0.52), Offset(w * 0.46, h * 0.63), p..strokeWidth = 1.8);
    canvas.drawLine(Offset(w * 0.46, h * 0.63), Offset(w * 0.65, h * 0.38), p);
  }
}

class _BrowserPainter extends _BasePainter {
  _BrowserPainter({super.color});
  @override
  _BrowserPainter withColor(Color c) => _BrowserPainter(color: c);

  @override
  void paint(Canvas canvas, Size size) {
    final p = strokePaint;
    final w = size.width;
    final h = size.height;
    final frame = RRect.fromLTRBR(
        w * 0.1, h * 0.15, w * 0.9, h * 0.85, const Radius.circular(4));
    canvas.drawRRect(frame, p);
    // Top bar
    canvas.drawLine(Offset(w * 0.1, h * 0.32), Offset(w * 0.9, h * 0.32), p);
    // Dots
    final dotPaint = Paint()..color = p.color..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.2, h * 0.235), 2.2, dotPaint);
    canvas.drawCircle(Offset(w * 0.28, h * 0.235), 2.2, dotPaint);
    canvas.drawCircle(Offset(w * 0.36, h * 0.235), 2.2, dotPaint);
  }
}

class _MetricsPainter extends _BasePainter {
  _MetricsPainter({super.color});
  @override
  _MetricsPainter withColor(Color c) => _MetricsPainter(color: c);

  @override
  void paint(Canvas canvas, Size size) {
    final p = strokePaint..strokeWidth = 2.0;
    final w = size.width;
    final h = size.height;
    // Bars
    canvas.drawLine(Offset(w * 0.2, h * 0.85), Offset(w * 0.2, h * 0.5), p);
    canvas.drawLine(Offset(w * 0.4, h * 0.85), Offset(w * 0.4, h * 0.3), p);
    canvas.drawLine(Offset(w * 0.6, h * 0.85), Offset(w * 0.6, h * 0.15), p);
    canvas.drawLine(Offset(w * 0.8, h * 0.85), Offset(w * 0.8, h * 0.4), p);
    // Base line
    canvas.drawLine(Offset(w * 0.1, h * 0.85), Offset(w * 0.9, h * 0.85), p..strokeWidth = 1.5);
  }
}

class _FilterPainter extends _BasePainter {
  _FilterPainter({super.color});
  @override
  _FilterPainter withColor(Color c) => _FilterPainter(color: c);

  @override
  void paint(Canvas canvas, Size size) {
    final p = strokePaint;
    final w = size.width;
    final h = size.height;
    final funnel = Path()
      ..moveTo(w * 0.12, h * 0.2)
      ..lineTo(w * 0.88, h * 0.2)
      ..lineTo(w * 0.58, h * 0.55)
      ..lineTo(w * 0.58, h * 0.8)
      ..lineTo(w * 0.42, h * 0.85)
      ..lineTo(w * 0.42, h * 0.55)
      ..close();
    canvas.drawPath(funnel, p);
  }
}
