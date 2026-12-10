import "package:material_ui/material_ui.dart";

/// A lightweight, dependency-free QR code renderer.
///
/// It builds a deterministic pseudo-QR matrix from the given [data] so the demo
/// always shows the same pattern for the same booking code. The layout includes
/// real finder, timing, and alignment patterns so it visually reads as a QRIS
/// code without pulling in an external package.
class QrCodeView extends StatelessWidget {
  const QrCodeView({
    super.key,
    required this.data,
    this.size = 220,
    this.foreground = const Color(0xFF061321),
  });

  final String data;
  final double size;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.07),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(size * 0.08),
      ),
      child: CustomPaint(
        painter: _QrPainter(data: data, color: foreground),
      ),
    );
  }
}

class _QrPainter extends CustomPainter {
  _QrPainter({required this.data, required this.color});

  final String data;
  final Color color;

  static const int _size = 29;

  @override
  void paint(Canvas canvas, Size size) {
    final grid = _buildMatrix(data);
    final cell = size.width / _size;
    final paint = Paint()
      ..color = color
      ..isAntiAlias = false;

    for (var row = 0; row < _size; row++) {
      for (var col = 0; col < _size; col++) {
        if (!grid[row][col]) continue;
        canvas.drawRect(
          Rect.fromLTWH(col * cell, row * cell, cell + 0.5, cell + 0.5),
          paint,
        );
      }
    }
  }

  static List<List<bool>> _buildMatrix(String data) {
    final grid = List<List<bool>>.generate(_size, (_) => List<bool>.filled(_size, false));
    final reserved = List<List<bool>>.generate(_size, (_) => List<bool>.filled(_size, false));

    void placeFinder(int top, int left) {
      for (var r = -1; r <= 7; r++) {
        for (var c = -1; c <= 7; c++) {
          final rr = top + r;
          final cc = left + c;
          if (rr < 0 || rr >= _size || cc < 0 || cc >= _size) continue;
          reserved[rr][cc] = true;
          if (r < 0 || r > 6 || c < 0 || c > 6) continue;
          final edge = r == 0 || r == 6 || c == 0 || c == 6;
          final center = r >= 2 && r <= 4 && c >= 2 && c <= 4;
          grid[rr][cc] = edge || center;
        }
      }
    }

    placeFinder(0, 0);
    placeFinder(0, _size - 7);
    placeFinder(_size - 7, 0);

    for (var i = 8; i < _size - 8; i++) {
      final on = i.isEven;
      grid[6][i] = on;
      reserved[6][i] = true;
      grid[i][6] = on;
      reserved[i][6] = true;
    }

    const alignTop = _size - 9;
    const alignLeft = _size - 9;
    for (var r = 0; r < 5; r++) {
      for (var c = 0; c < 5; c++) {
        final rr = alignTop + r;
        final cc = alignLeft + c;
        reserved[rr][cc] = true;
        final edge = r == 0 || r == 4 || c == 0 || c == 4;
        grid[rr][cc] = edge || (r == 2 && c == 2);
      }
    }

    grid[_size - 8][8] = true;
    reserved[_size - 8][8] = true;

    var hash = 2166136261;
    for (final unit in data.codeUnits) {
      hash ^= unit;
      hash = (hash * 16777619) & 0xFFFFFFFF;
    }
    var state = hash == 0 ? 987654321 : hash;

    int next() {
      state = (state * 1103515245 + 12345) & 0x7FFFFFFF;
      return state;
    }

    for (var row = 0; row < _size; row++) {
      for (var col = 0; col < _size; col++) {
        if (reserved[row][col]) continue;
        grid[row][col] = next() % 100 < 48;
      }
    }

    return grid;
  }

  @override
  bool shouldRepaint(covariant _QrPainter oldDelegate) {
    return oldDelegate.data != data || oldDelegate.color != color;
  }
}
