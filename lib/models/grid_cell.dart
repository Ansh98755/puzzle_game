class GridCell {
  final int value;
  final bool isMatched;
  GridCell({required this.value, this.isMatched = false});

  GridCell copyWith({int? value, bool? isMatched}) {
    return GridCell(
      value: value ?? this.value,
      isMatched: isMatched ?? this.isMatched,
    );
  }
}
