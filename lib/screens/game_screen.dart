import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../blocs/game/game_bloc.dart';
import '../blocs/game/game_event.dart';
import '../blocs/game/game_state.dart';
import '../widgets/grid_view_widget.dart';

class GameScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            "Puzzle Game",
            style: GoogleFonts.quicksand(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: BlocConsumer<GameBloc, GameState>(
          listener: (context, state) {
            // 🎉 Show win popup
            if (state.status == GameStatus.won) {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) {
                  return Center(
                    child: Container(
                      width: 300,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Colors.pinkAccent, Colors.orangeAccent],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(color: Colors.black26, blurRadius: 10),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Lottie.asset("assets/animations/winner.json",
                              repeat: false, height: 120),
                          const SizedBox(height: 10),
                          Text(
                            "🎉 You Won!",
                            style: GoogleFonts.quicksand(
                                fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: () {
                              BlocProvider.of<GameBloc>(context).add(NextLevelRequested());
                              Navigator.pop(context); // close popup
                              Navigator.pop(context); // back to level selector
                            },
                            child: const Text("Next Level",
                                style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }

            // 🚨 Show "no hint" popup if hintPair is empty
            if (state.hintPair != null && state.hintPair!.isEmpty) {
              Future.microtask(() {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("No Hints Available"),
                    content: const Text("No valid pairs are left to hint!"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("OK"),
                      )
                    ],
                  ),
                );
              });
            }
          },
          builder: (context, state) {
            return Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4facfe), Color(0xFF00f2fe), Color(0xFFf093fb)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // ⏱ Time Display
                    Padding(
                      padding: const EdgeInsets.only(top: 50),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '⏱ Time Left: ${state.timeLeft}s',
                          style: const TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Game Grid
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: GridViewWidget(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // 🎮 Control Buttons
                    Wrap(
                      alignment: WrapAlignment.spaceEvenly,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ElevatedButton.icon(
                          icon: const Icon(Icons.add_box, color: Colors.white),
                          label: Text(
                            "Add Row (${state.addRowsLeft})",
                            style: TextStyle(color: Colors.grey),
                          ),
                          onPressed: state.addRowsLeft > 0 && state.status == GameStatus.running
                              ? () => BlocProvider.of<GameBloc>(context).add(AddRowPressed())
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                        ElevatedButton.icon(
                          icon: const Icon(Icons.lightbulb, color: Colors.yellow),
                          label: const Text("Hint"),
                          onPressed: () => BlocProvider.of<GameBloc>(context).add(ShowHint()),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                        ElevatedButton.icon(
                          icon: const Icon(Icons.refresh, color: Colors.white),
                          label: const Text(
                            "Restart",
                          ),
                          onPressed: () => BlocProvider.of<GameBloc>(context).add(RestartLevel()),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
