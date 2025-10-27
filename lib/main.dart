import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'presentation/ui/screens/game_screen.dart';
import 'providers/game_state_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => GameStateProvider(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: GameScreen(),
      ),
    ),
  );
}
