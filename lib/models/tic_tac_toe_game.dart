enum TicTacToeResult { playing, playerWon, computerWon, draw }

class TicTacToeGame {
  List<String> board = List.filled(9, '');
  TicTacToeResult result = TicTacToeResult.playing;

  bool playAt(int index, String mark) {
    if (result != TicTacToeResult.playing ||
        index < 0 ||
        index >= board.length ||
        board[index].isNotEmpty) {
      return false;
    }
    board[index] = mark;
    _updateResult();
    return true;
  }

  int? chooseComputerMove() {
    final empty = <int>[
      for (var index = 0; index < board.length; index++)
        if (board[index].isEmpty) index,
    ];
    if (empty.isEmpty) {
      return null;
    }

    for (final index in empty) {
      if (_wouldWin(index, 'O')) {
        return index;
      }
    }
    for (final index in empty) {
      if (_wouldWin(index, 'X')) {
        return index;
      }
    }
    if (board[4].isEmpty) {
      return 4;
    }
    return empty.first;
  }

  bool _wouldWin(int index, String mark) {
    board[index] = mark;
    final won = _hasWon(mark);
    board[index] = '';
    return won;
  }

  void _updateResult() {
    if (_hasWon('X')) {
      result = TicTacToeResult.playerWon;
    } else if (_hasWon('O')) {
      result = TicTacToeResult.computerWon;
    } else if (board.every((cell) => cell.isNotEmpty)) {
      result = TicTacToeResult.draw;
    }
  }

  bool _hasWon(String mark) {
    const lines = <List<int>>[
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];
    return lines.any((line) => line.every((index) => board[index] == mark));
  }

  void reset() {
    board = List.filled(9, '');
    result = TicTacToeResult.playing;
  }
}
