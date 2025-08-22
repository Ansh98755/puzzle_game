import 'package:flutter/material.dart';
import '../models/grid_cell.dart';
class GridCellWidget extends StatelessWidget {
  final GridCell cell;
  final bool isSelected;
  final bool isHint;
  final VoidCallback onTap;

  const GridCellWidget({Key? key, required this.cell, required this.isSelected, this.isHint = false, required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final faded = cell.isMatched;
    return GestureDetector(
      onTap: cell.value == 0 ? null : onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: isSelected ? Colors.blue : Colors.grey),
          color: faded ? Colors.grey[300] : Colors.white,
          boxShadow: isHint
              ? [
            BoxShadow(
              color: Colors.orange.withOpacity(0.8),
              blurRadius: 10,
              spreadRadius: 1,
              offset: Offset(0, 0),
            ),
          ]
              : [],
        ),
        child: Center(
          child: Text(
            cell.value == 0 ? '' : '${cell.value}',
            style: TextStyle(
              fontSize: 22,
              color: faded ? Colors.grey : Colors.black,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
