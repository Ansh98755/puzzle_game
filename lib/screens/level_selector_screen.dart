import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../blocs/game/game_bloc.dart';
import '../blocs/game/game_event.dart';
import 'game_screen.dart';
import '../models/level.dart';

class LevelSelectorScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          "Select Level",
          style: GoogleFonts.quicksand(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // Gradient Background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF4facfe), // light blue
                  Color(0xFF00f2fe), // cyan
                  Color(0xFFf093fb),],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Decorative floating stickers (Lottie animations or PNGs)
          Positioned(
            top: 30,
            right: -20,
            child: Opacity(
              opacity: 0.2,
              child: Lottie.asset(
                'assets/animations/stars.json',
                width: 200,
                repeat: true,
              ),
            ),
          ),
          Positioned(
            bottom: 10,
            left: 10,
            child: Opacity(
              opacity: 0.15,
              child: Lottie.asset(
                'assets/animations/gamepad.json',
                width: 180,
                repeat: true,
              ),
            ),
          ),

          // Grid of levels
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 80, bottom: 40),
              itemCount: levels.length,
              itemBuilder: (context, idx) {
                // alternate alignment for zig-zag look
                bool isLeft = idx % 2 == 0;

                return Align(
                  alignment: isLeft ? Alignment.centerLeft : Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      BlocProvider.of<GameBloc>(context).add(StartLevel(idx));
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BlocProvider.value(
                            value: BlocProvider.of<GameBloc>(context),
                            child: GameScreen(),
                          ),
                        ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 0, horizontal: 30),
                      padding: EdgeInsets.all(20),
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Colors.orangeAccent, Colors.deepOrange],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8,
                            offset: Offset(3, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.videogame_asset, size: 40, color: Colors.white),
                          SizedBox(height: 10),
                          Text(
                            "Level ${idx + 1}",
                            style: GoogleFonts.quicksand(
                              fontSize: 20,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  color: Colors.black38,
                                  blurRadius: 4,
                                )
                              ],
                            ),
                          ),
                          Text(
                            "${levels[idx].rows}x${levels[idx].cols}",
                            style: TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
