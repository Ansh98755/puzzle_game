import 'package:equatable/equatable.dart';

abstract class GameEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class StartLevel extends GameEvent {
  final int levelIndex;

  StartLevel(this.levelIndex);

  @override
  List<Object?> get props => [levelIndex];
}

class CellTapped extends GameEvent {
  final int index;

  CellTapped(this.index);

  @override
  List<Object?> get props => [index];
}

class AddRowPressed extends GameEvent {}

class TimerTicked extends GameEvent {}

class RestartLevel extends GameEvent {}

class NextLevelRequested extends GameEvent {}

class ShowHint extends GameEvent {}
