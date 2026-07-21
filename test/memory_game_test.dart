import 'dart:math';

import 'package:flutter_arcade/models/memory_game.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('matching cards remain revealed', () {
    final game = MemoryGame(random: Random(7));
    final first = 0;
    final second = game.cards.indexWhere(
      (card) => card.symbol == game.cards[first].symbol,
      first + 1,
    );
    game.reveal(first);
    game.reveal(second);
    expect(game.resolvePair(first, second), isTrue);
    expect(game.cards[first].matched, isTrue);
    expect(game.cards[second].matched, isTrue);
  });
}
