import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Color noteColorByDeadlineOptimized(DateTime? deadline, DateTime today) {
  if (deadline == null) return Colors.yellow.shade300;

  final dl = DateTime(deadline.year, deadline.month, deadline.day);
  final diffDays = dl.difference(today).inDays;

  if (diffDays < 0) return Colors.red.shade900;
  if (diffDays <= 1) return Colors.red.shade400;
  if (diffDays <= 3) return Colors.orange.shade400;
  if (diffDays <= 7) return Colors.lightGreen.shade400;
  
  return Colors.green.shade400;
}

/// Fungsi Original (Asumsi isi logic-nya serupa namun menghitung 'today' di dalam loop/fungsi)
Color noteColorByDeadline(DateTime? deadline) {
  if (deadline == null) return Colors.yellow.shade300;
  
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  
  final dl = DateTime(deadline.year, deadline.month, deadline.day);
  final diffDays = dl.difference(today).inDays;

  if (diffDays < 0) return Colors.red.shade900;
  if (diffDays <= 1) return Colors.red.shade400;
  if (diffDays <= 3) return Colors.orange.shade400;
  if (diffDays <= 7) return Colors.lightGreen.shade400;
  
  return Colors.green.shade400;
}

/// --- BAGIAN 2 & 3: UNIT TEST & PERFORMANCE TESTING ---
void main() {
  test('Performance compare: original vs optimized noteColorByDeadline', () {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Generate 200.000 data deadline secara acak untuk testing
    final deadlines = List<DateTime?>.generate(200000, (i) {
      if (i % 10 == 0) return null;
      return today.add(Duration(days: (i % 30) - 10));
    }); // List.generate

    // 1. Test Performa Fungsi Original
    final swOriginal = Stopwatch()..start();
    for (final d in deadlines) {
      noteColorByDeadline(d);
    }
    swOriginal.stop();

    // 2. Test Performa Fungsi Optimized
    final swOptimized = Stopwatch()..start();
    for (final d in deadlines) {
      noteColorByDeadlineOptimized(d, today);
    }
    swOptimized.stop();

    // Output untuk laporan praktikum
    // ignore: avoid_print
    print('Original ms: ${swOriginal.elapsedMilliseconds}');
    // ignore: avoid_print
    print('Optimized ms: ${swOptimized.elapsedMilliseconds}');

    // Sanity check untuk memastikan fungsi berjalan benar
    expect(noteColorByDeadline(null), Colors.yellow.shade300);
  });
}