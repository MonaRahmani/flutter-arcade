import 'package:flutter_arcade/models/tic_tac_toe_game.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('player can win across a row', () {
    final game = TicTacToeGame();
    game.playAt(0, 'X');
    game.playAt(3, 'O');
    game.playAt(1, 'X');
    game.playAt(4, 'O');
    game.playAt(2, 'X');
    expect(game.result, TicTacToeResult.playerWon);
  });

  test('computer blocks an immediate player win', () {
    final game = TicTacToeGame();
    game.playAt(0, 'X');
    game.playAt(4, 'O');
    game.playAt(1, 'X');
    expect(game.chooseComputerMove(), 2);
  });
}
