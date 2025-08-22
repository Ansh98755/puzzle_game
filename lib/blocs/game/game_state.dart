import 'package:equatable/equatable.dart';
import '../../models/grid_cell.dart';

enum GameStatus { initial, running, won, lost }

class GameState extends Equatable {
  final List<GridCell> grid;
  final int? selected;
  final int timeLeft;
  final GameStatus status;
  final int levelIdx;
  final int rows, cols;
  final int addRowsLeft;
  final List<int>? hintPair; // new field for hint cells

  GameState({
    required this.grid,
    required this.selected,
    required this.timeLeft,
    required this.status,
    required this.levelIdx,
    required this.rows,
    required this.cols,
    required this.addRowsLeft,
    this.hintPair,
  });

  GameState copyWith({
    List<GridCell>? grid,
    int? selected,
    int? timeLeft,
    GameStatus? status,
    int? levelIdx,
    int? rows,
    int? cols,
    int? addRowsLeft,
    List<int>? hintPair,
  }) {
    return GameState(
      grid: grid ?? this.grid,
      selected: selected,
      timeLeft: timeLeft ?? this.timeLeft,
      status: status ?? this.status,
      levelIdx: levelIdx ?? this.levelIdx,
      rows: rows ?? this.rows,
      cols: cols ?? this.cols,
      addRowsLeft: addRowsLeft ?? this.addRowsLeft,
      hintPair: hintPair ?? this.hintPair,
    );
  }

  @override
  List<Object?> get props => [
    grid,
    selected,
    timeLeft,
    status,
    levelIdx,
    rows,
    cols,
    addRowsLeft,
    hintPair,
  ];
}
