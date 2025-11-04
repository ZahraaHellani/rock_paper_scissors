
import 'package:flutter/material.dart';
import 'dart:math';

import 'package:flutter_emoji/flutter_emoji.dart';

void main() {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: RPSGame()));
}

enum Move {
  rock('✊'),
  paper('🖐️'),
  scissors('✌️');

  final String symbol;
  const Move(this.symbol);
}

enum Outcome {
  win('Winner! 🏆'),
  lose('Loser! ⛔'),
  tie('Tie! 🫡');

  final String message;
  const Outcome(this.message);
}

String getOutcome(Move player, Move computer) {
  if (player == computer) return Outcome.tie.message;
  if ((player == Move.rock && computer == Move.scissors) ||
      (player == Move.scissors && computer == Move.paper) ||
      (player == Move.paper && computer == Move.rock)) {
    return Outcome.win.message;
  } else {
    return Outcome.lose.message;
  }
}

Move getRandomMove() {
  return Move.values[Random().nextInt(3)];
}

class RPSGame extends StatefulWidget {
  const RPSGame({super.key});

  @override
  State<RPSGame> createState() => _RPSGameState();
}

class _RPSGameState extends State<RPSGame> {
  Move? _playerMove;
  Move? _computerMove;
  String _resultMessage = 'Its Your Turn!';
  final String _playerName = 'You';
  final String _computerName = 'Computer';
  var question = Emoji('question', '❓');
  var restart = Emoji('restart', '🔄');
  int _playerScore = 0;
  int _computerScore = 0;

  void playGame(Move playerChoice) {
    final computerChoice = getRandomMove();
    final outcome = getOutcome(playerChoice, computerChoice);

    if (outcome == Outcome.win.message) {
      _playerScore++;
    } else if (outcome == Outcome.lose.message) {
      _computerScore++;
    }

    setState(() {
      _playerMove = playerChoice;
      _computerMove = computerChoice;
      _resultMessage = outcome;
    });
  }

  void _resetGame() {
    setState(() {
      _playerMove = null;
      _computerMove = null;
      _resultMessage = 'Make your Move!';
      _computerScore = 0;
      _playerScore = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(color: Color.fromRGBO(6, 109, 49, 1)),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Let's Play Rock-Paper-Scissors",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  ),
                  ),
                  SizedBox(height: 30),
                Text(
                  '$_playerName: ${_playerMove?.symbol ?? question.code}',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  '$_computerName: ${_computerMove?.symbol ?? question.code}',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 50),
                Text(
                  _resultMessage,
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () => playGame(Move.rock),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0x00000000),
                        foregroundColor: Colors.black,
                        padding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 20,
                        ),
                      ),
                      child: Image.asset(
                        'assets/images/rock.jpg',
                        width: 70,
                        height: 70,
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () => playGame(Move.paper),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0x00000000),
                        foregroundColor: Colors.black,
                        padding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 20,
                        ),
                      ),
                      child: Image.asset(
                        'assets/images/paper.jpeg',
                        width: 70,
                        height: 70,
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () => playGame(Move.scissors),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0x00000000),
                        foregroundColor: Colors.black,
                        padding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 20,
                        ),
                      ),
                      child: Image.asset(
                        'assets/images/scissors.jpeg',
                        width: 70,
                        height: 70,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Your score: $_playerScore',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 30),
                    Text(
                      'Computer score: $_computerScore',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),
                ElevatedButton(
                  onPressed: _resetGame,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0x00000000),
                    foregroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  ),
                  child: Text(restart.code, style: TextStyle(fontSize: 30)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
