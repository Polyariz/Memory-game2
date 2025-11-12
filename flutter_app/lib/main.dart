import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/game_provider.dart';
import 'screens/game_screen.dart';
import 'models/game_constants.dart';

void main() {
  runApp(const MyApp());
}

/// Главное приложение Memory Game
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GameProvider(),
      child: MaterialApp(
        title: 'Memory Game',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: GameConstants.primaryColor,
          scaffoldBackgroundColor: GameConstants.backgroundColor,
          fontFamily: 'Roboto',
          colorScheme: ColorScheme.fromSeed(
            seedColor: GameConstants.primaryColor,
            primary: GameConstants.primaryColor,
          ),
          useMaterial3: true,
        ),
        home: const GameScreen(),
      ),
    );
  }
}
