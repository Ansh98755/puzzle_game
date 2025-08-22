class Level {
  final int rows, cols, addRowLimit, numberMin, numberMax;
  Level({
    required this.rows,
    required this.cols,
    required this.addRowLimit,
    required this.numberMin,
    required this.numberMax,
  });
}

List<Level> levels = [
  Level(rows: 4, cols: 5, addRowLimit: 2, numberMin: 1, numberMax: 9),
  Level(rows: 5, cols: 6, addRowLimit: 3, numberMin: 1, numberMax: 10),
  Level(rows: 6, cols: 7, addRowLimit: 4, numberMin: 1, numberMax: 12),
];
