import 'dart:async';

import 'package:flutter/material.dart';

import '../models/memory_game.dart';
import '../services/game_audio.dart';
import '../widgets/game_scaffold.dart';

class MemoryScreen extends StatefulWidget {
  const MemoryScreen({super.key});

  @override
  State<MemoryScreen> createState() => _MemoryScreenState();
}

class _MemoryScreenState extends State<MemoryScreen> {
  final _game = MemoryGame();
  final _audio = GameAudio();
  final List<int> _selected = [];
  bool _resolving = false;
  int _round = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_audio.startMusic());
  }

  @override
  void dispose() {
    unawaited(_audio.dispose());
    super.dispose();
  }

  Future<void> _flip(int index) async {
    if (_resolving || !_game.reveal(index)) {
      return;
    }
    setState(() => _selected.add(index));
    if (_selected.length < 2) {
      return;
    }

    _resolving = true;
    final round = _round;
    final first = _selected[0];
    final second = _selected[1];
    await Future<void>.delayed(const Duration(milliseconds: 650));
    if (!mounted || round != _round) {
      return;
    }
    _game.resolvePair(first, second);
    _selected.clear();
    _resolving = false;
    setState(() {});
    if (_game.result == MemoryResult.won) {
      await _audio.playWin();
    } else if (_game.result == MemoryResult.lost) {
      await _audio.playLose();
    }
  }

  void _reset() => setState(() {
        _round++;
        _selected.clear();
        _resolving = false;
        _game.reset();
      });

  String get _status => switch (_game.result) {
        MemoryResult.won => 'All pairs found! 🎉',
        MemoryResult.lost => 'Out of turns — try again!',
        MemoryResult.playing => 'Turn ${_game.turns} of ${MemoryGame.maxTurns}',
      };

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Memory Match',
      muted: _audio.muted,
      onToggleMute: () async {
        await _audio.setMuted(!_audio.muted);
        if (mounted) {
          setState(() {});
        }
      },
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _status,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 24),
                Flexible(
                  child: AspectRatio(
                    aspectRatio: 3 / 4,
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _game.cards.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                      ),
                      itemBuilder: (context, index) {
                        final card = _game.cards[index];
                        final faceUp = card.revealed || card.matched;
                        return Semantics(
                          button: true,
                          label: faceUp ? card.symbol : 'Hidden card',
                          child: Material(
                            color: faceUp
                                ? Colors.white
                                : const Color(0xFF00B894),
                            borderRadius: BorderRadius.circular(16),
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              onTap: () => _flip(index),
                              child: Center(
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 180),
                                  child: Text(
                                    faceUp ? card.symbol : '?',
                                    key: ValueKey(faceUp),
                                    style: TextStyle(
                                      fontSize: faceUp ? 38 : 32,
                                      fontWeight: FontWeight.w900,
                                      color: faceUp
                                          ? const Color(0xFF272343)
                                          : Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: _reset,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Shuffle & restart'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
