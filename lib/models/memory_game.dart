import 'dart:math';

enum MemoryResult { playing, won, lost }

class MemoryCard {
  MemoryCard(this.symbol);

  final String symbol;
  bool revealed = false;
  bool matched = false;
}

class MemoryGame {
  MemoryGame({Random? random}) : _random = random ?? Random() {
    reset();
  }

  static const int maxTurns = 18;
  final Random _random;
  late List<MemoryCard> cards;
  int turns = 0;
  MemoryResult result = MemoryResult.playing;

  void reset() {
    const symbols = ['🍓', '🚀', '🐼', '🌈', '⚽', '🎸'];
    final shuffled = [...symbols, ...symbols]..shuffle(_random);
    cards = shuffled.map(MemoryCard.new).toList();
    turns = 0;
    result = MemoryResult.playing;
  }

  bool reveal(int index) {
    if (result != MemoryResult.playing ||
        index < 0 ||
        index >= cards.length ||
        cards[index].revealed ||
        cards[index].matched) {
      return false;
    }
    cards[index].revealed = true;
    return true;
  }

  bool resolvePair(int first, int second) {
    turns++;
    final isMatch = cards[first].symbol == cards[second].symbol;
    if (isMatch) {
      cards[first].matched = true;
      cards[second].matched = true;
      if (cards.every((card) => card.matched)) {
        result = MemoryResult.won;
      }
    } else {
      cards[first].revealed = false;
      cards[second].revealed = false;
    }
    if (turns >= maxTurns && result != MemoryResult.won) {
      result = MemoryResult.lost;
    }
    return isMatch;
  }
}
