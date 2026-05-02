import 'dart:math';

class Stats {
  static double normalPDF(double x, double mu, double sigma) {
    return exp(-0.5 * pow((x - mu) / sigma, 2)) /
        (sigma * sqrt(2 * pi));
  }

  static double normalCDF(double z) {
    return 0.5 * (1 + erf(z / sqrt(2)));
  }

  static double erf(double x) {
    const a = [
      0.254829592,
      -0.284496736,
      1.421413741,
      -1.453152027,
      1.061405429
    ];
    const p = 0.3275911;
    final sign = x < 0 ? -1 : 1;
    x = x.abs();
    final t = 1 / (1 + p * x);
    double y = 1;
    for (int i = 0; i < a.length; i++) {
      y -= a[i] * pow(t, i + 1);
    }
    return sign * (1 - y * exp(-x * x));
  }

  static double poissonCDF(double lambda, int k) {
    double sum = 0;
    double term = exp(-lambda);
    for (int i = 0; i <= k; i++) {
      sum += term;
      if (i < k) term *= lambda / (i + 1);
    }
    return sum;
  }

  // 正規化定数なしのt分布PDF（描画用）
  static double tPDFUnnormalized(double x, int df) {
    return pow(1 + x * x / df, -(df + 1) / 2.0).toDouble();
  }

  // 正規化したt分布PDF
  static double tPDF(double x, int df) {
    final num = _gamma((df + 1) / 2.0);
    final den = sqrt(df * pi) * _gamma(df / 2.0);
    return (num / den) * pow(1 + x * x / df, -(df + 1) / 2.0);
  }

  // スターリング近似によるガンマ関数
  static double _gamma(double z) {
    if (z < 0.5) return pi / (sin(pi * z) * _gamma(1 - z));
    z -= 1;
    double x = 0.99999999999980993;
    const c = [
      676.5203681218851,
      -1259.1392167224028,
      771.32342877765313,
      -176.61502916214059,
      12.507343278686905,
      -0.13857109526572012,
      9.9843695780195716e-6,
      1.5056327351493116e-7,
    ];
    for (int i = 0; i < c.length; i++) {
      x += c[i] / (z + i + 1);
    }
    final t = z + c.length - 0.5;
    return sqrt(2 * pi) * pow(t, z + 0.5) * exp(-t) * x;
  }
}
