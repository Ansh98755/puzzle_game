import 'dart:async';
import 'dart:math';

import 'package:bloc/bloc.dart';
import '../../models/grid_cell.dart';
import '../../models/level.dart';
import 'game_event.dart';
import 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  static const int timePerLevel = 120;

  Timer? _timer;

  GameBloc() : super(_initialState()) {
    on<StartLevel>(_onStartLevel);
    on<CellTapped>(_onCellTapped);
    on<AddRowPressed>(_onAddRowPressed);
    on<TimerTicked>(_onTimerTicked);
    on<RestartLevel>(_onRestartLevel);
    on<NextLevelRequested>(_onNextLevelRequested);
    on<ShowHint>(_onShowHint);
  }

  static GameState _initialState() {
    final lvl = levels[0];
    return GameState(
      grid: _generatePairedGrid(lvl.rows, lvl.cols, lvl.numberMin, lvl.numberMax),
      selected: null,
      timeLeft: timePerLevel,
      status: GameStatus.initial,
      levelIdx: 0,
      rows: lvl.rows,
      cols: lvl.cols,
      addRowsLeft: lvl.addRowLimit,
      hintPair: null,
    );
  }

  // Generate grid with guaranteed pairs of numbers
  static List<GridCell> _generatePairedGrid(int rows, int cols, int min, int max) {
    final rand = Random();
    final totalCells = rows * cols;

    // Ensure even number of cells; if odd, one cell will be empty (0)
    int pairsCount = totalCells ~/ 2;

    List<int> pairs = [];

    // Generate pairs - choose number randomly for each pair
    // Optionally, you can generate pairs with sum 10 instead of equal pairs if desired
    for (int i = 0; i < pairsCount; i++) {
      int num = min + rand.nextInt(max - min + 1);
      pairs.add(num);
      pairs.add(num);
    }

    // Add an empty cell if totalCells is odd
    if (totalCells % 2 != 0) {
      pairs.add(0);
    }

    // Shuffle pairs randomly to distribute on grid
    pairs.shuffle(rand);

    // Convert pairs list to GridCell list
    return pairs.map((value) => GridCell(value: value)).toList();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      add(TimerTicked());
    });
  }

  void _onStartLevel(StartLevel event, Emitter<GameState> emit) {
    final lvl = levels[event.levelIndex];
    emit(GameState(
      grid: _generatePairedGrid(lvl.rows, lvl.cols, lvl.numberMin, lvl.numberMax),
      selected: null,
      timeLeft: timePerLevel,
      status: GameStatus.running,
      levelIdx: event.levelIndex,
      rows: lvl.rows,
      cols: lvl.cols,
      addRowsLeft: lvl.addRowLimit,
      hintPair: null,
    ));
    _startTimer();
  }

  void _onCellTapped(CellTapped event, Emitter<GameState> emit) async {
    if (state.status != GameStatus.running) return;

    int idx = event.index;
    final grid = state.grid;
    final cell = grid[idx];

    if (cell.value == 0 || cell.isMatched) return;

    if (state.selected == null) {
      emit(state.copyWith(selected: idx));
      return;
    }

    int firstIdx = state.selected!;
    if (firstIdx == idx) {
      emit(state.copyWith(selected: null));
      return;
    }

    var first = grid[firstIdx];
    if (!first.isMatched && !cell.isMatched) {
      bool isMatch = first.value == cell.value || first.value + cell.value == 10;

      // temporarily show both selected
      emit(state.copyWith(selected: idx));
      await Future.delayed(Duration(milliseconds: 300)); // pause 0.3s for animation

      List<GridCell> ng = List.from(grid);
      if (isMatch) {
        List<GridCell> ng = List.from(grid);
        ng[firstIdx] = first.copyWith(isMatched: true);
        ng[idx] = cell.copyWith(isMatched: true);

        bool won = ng.every((c) => c.value == 0 || c.isMatched);

        // Emit instantly
        emit(state.copyWith(
          grid: ng,
          selected: null,
          status: won ? GameStatus.won : state.status,
        ));

        if (won) _timer?.cancel();
        return;
      }

    } else {
      emit(state.copyWith(selected: null));
    }
  }


  void _onAddRowPressed(AddRowPressed event, Emitter<GameState> emit) {
    if (state.addRowsLeft <= 0 || state.status != GameStatus.running) return;
    final lvl = levels[state.levelIdx];
    final rand = Random();
    List<GridCell> ng = List.from(state.grid);
    int cols = state.cols;
    for (int i = 0; i < ng.length - cols; i++) {
      ng[i] = ng[i + cols];
    }
    // New row with random paired numbers not guaranteed here, you may want to improve this logic
    for (int i = ng.length - cols; i < ng.length; i++) {
      ng[i] = GridCell(value: lvl.numberMin + rand.nextInt(lvl.numberMax - lvl.numberMin + 1));
    }
    emit(state.copyWith(grid: ng, addRowsLeft: state.addRowsLeft - 1, selected: null, hintPair: null));
  }

  void _onTimerTicked(TimerTicked event, Emitter<GameState> emit) {
    if (state.status != GameStatus.running) return;
    int time = state.timeLeft - 1;
    if (time <= 0) {
      _timer?.cancel();
      emit(state.copyWith(timeLeft: 0, status: GameStatus.lost));
    } else {
      emit(state.copyWith(timeLeft: time));
    }
  }

  void _onRestartLevel(RestartLevel event, Emitter<GameState> emit) {
    add(StartLevel(state.levelIdx));
  }

  void _onNextLevelRequested(NextLevelRequested event, Emitter<GameState> emit) {
    int nextLevel = (state.levelIdx + 1) % levels.length;
    add(StartLevel(nextLevel));
  }

  void _onShowHint(ShowHint event, Emitter<GameState> emit) {
    final grid = state.grid;
    for (int i = 0; i < grid.length; i++) {
      for (int j = i + 1; j < grid.length; j++) {
        var c1 = grid[i];
        var c2 = grid[j];
        if (!c1.isMatched && !c2.isMatched && c1.value > 0 && c2.value > 0) {
          if (c1.value == c2.value || c1.value + c2.value == 10) {
            emit(state.copyWith(hintPair: [i, j]));
            return;
          }
        }
      }
    }
    emit(state.copyWith(hintPair: null));
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
