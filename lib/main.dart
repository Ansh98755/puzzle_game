import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/game/game_bloc.dart';
import 'screens/user_guide_screen.dart';
import 'screens/level_selector_screen.dart';

void main() {
  runApp(NumberPuzzleApp());
}
class NumberPuzzleApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GameBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Number Master Puzzle',
        home: UserGuideScreenWrapper(),
      ),
    );
  }
}

class UserGuideScreenWrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return UserGuideScreen(
      onStart: () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => LevelSelectorScreen()),
        );
      },
    );
  }
}

