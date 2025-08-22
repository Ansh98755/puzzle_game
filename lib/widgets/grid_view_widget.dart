import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/game/game_bloc.dart';
import '../blocs/game/game_event.dart';
import '../blocs/game/game_state.dart';
import 'grid_cell_widget.dart';
class GridViewWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameBloc, GameState>(
      builder: (context, state) {
        final rows = state.rows;
        final cols = state.cols;
        final hintPair = state.hintPair ?? [];

        return GridView.count(
          crossAxisCount: cols,
          shrinkWrap: true,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
          children: List.generate(rows * cols, (i) {
            bool isHint = hintPair.contains(i);
            return GridCellWidget(
              cell: state.grid[i],
              isSelected: i == state.selected,
              isHint: isHint,
              onTap: () => BlocProvider.of<GameBloc>(context).add(CellTapped(i)),
            );
          }),
        );
      },
    );
  }
}
