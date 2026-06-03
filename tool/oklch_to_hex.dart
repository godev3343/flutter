// tool/oklch_to_hex.dart
// Одноразовый конвертер OKLCH -> sRGB (8-bit hex) для генерации app_colors.dart.
// Запуск: dart run tool/oklch_to_hex.dart
// Алгоритм: OKLCH -> OKLab -> linear sRGB (Björn Ottosson) -> sRGB gamma -> clamp.
import 'dart:math' as math;

({int r, int g, int b}) oklchToSrgb(double L, double C, double H) {
  final hRad = H * math.pi / 180.0;
  final a = C * math.cos(hRad);
  final b = C * math.sin(hRad);

  final l_ = L + 0.3963377774 * a + 0.2158037573 * b;
  final m_ = L - 0.1055613458 * a - 0.0638541728 * b;
  final s_ = L - 0.0894841775 * a - 1.2914855480 * b;

  final l = l_ * l_ * l_;
  final m = m_ * m_ * m_;
  final s = s_ * s_ * s_;

  final lr = 4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s;
  final lg = -1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s;
  final lb = -0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s;

  int enc(double x) {
    final v = x <= 0.0031308 ? 12.92 * x : 1.055 * math.pow(x, 1 / 2.4) - 0.055;
    return (v.clamp(0.0, 1.0) * 255).round();
  }

  return (r: enc(lr), g: enc(lg), b: enc(lb));
}

String hex(double L, double C, double H, [double alpha = 1.0]) {
  final c = oklchToSrgb(L, C, H);
  final a = (alpha.clamp(0.0, 1.0) * 255).round();
  String h(int v) => v.toRadixString(16).padLeft(2, '0').toUpperCase();
  return '0x${h(a)}${h(c.r)}${h(c.g)}${h(c.b)}';
}

void main() {
  final tokens = <String, List<double>>{
    'background': [0.16, 0.012, 270],
    'surface': [0.24, 0.014, 270],
    'surfaceHi': [0.30, 0.016, 270],
    'foreground': [0.97, 0.005, 270],
    'textDim': [0.72, 0.012, 270],
    'textMute': [0.52, 0.012, 270],
    'popover': [0.21, 0.014, 270],
    'primary': [0.88, 0.18, 130],
    'primaryForeground': [0.18, 0.04, 130],
    'destructive': [0.66, 0.2, 25],
  };
  final alphaTokens = <String, List<double>>{
    'border': [0.40, 0.012, 270, 0.45],
    'glassBg': [0.18, 0.012, 270, 0.78],
  };
  final vibes = <String, List<double>>{
    'calm': [0.78, 0.10, 230],
    'active': [0.74, 0.18, 35],
    'productive': [0.78, 0.10, 280],
    'romantic': [0.78, 0.14, 360],
    'musical': [0.78, 0.18, 320],
    'gaming': [0.82, 0.16, 100],
    'networking': [0.82, 0.12, 165],
  };

  print('--- tokens ---');
  tokens.forEach((k, v) => print('$k = Color(${hex(v[0], v[1], v[2])});'));
  print('--- alpha tokens ---');
  alphaTokens
      .forEach((k, v) => print('$k = Color(${hex(v[0], v[1], v[2], v[3])});'));
  print('--- vibes (value / glow@.45) ---');
  vibes.forEach((k, v) => print(
      '$k value=Color(${hex(v[0], v[1], v[2])}) glow=Color(${hex(v[0], v[1], v[2], 0.45)})'));
}
