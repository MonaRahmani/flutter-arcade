import 'dart:async';

import 'package:flutter/material.dart';

import '../models/tic_tac_toe_game.dart';
import '../services/game_audio.dart';
import '../widgets/game_scaffold.dart';

class TicTacToeScreen extends StatefulWidget {
  const TicTacToeScreen({super.key});

  @override
  State<TicTacToeScreen> createState() => _TicTacToeScreenState();
}

class _TicTacToeScreenState extends State<TicTacToeScreen> {
  final _game = TicTacToeGame();
  final _audio = GameAudio();
  bool _computerThinking = false;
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

  Future<void> _play(int index) async {
    if (_computerThinking || !_game.playAt(index, 'X')) {
      return;
    }
    setState(() {});
    if (_game.result != TicTacToeResult.playing) {
      await _finish();
      return;
    }

    setState(() => _computerThinking = true);
    final round = _round;
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (!mounted || round != _round) {
      return;
    }
    final move = _game.chooseComputerMove();
    if (move != null) {
      _game.playAt(move, 'O');
    }
    setState(() => _computerThinking = false);
    if (_game.result != TicTacToeResult.playing) {
      await _finish();
    }
  }

  Future<void> _finish() async {
    if (_game.result == TicTacToeResult.playerWon) {
      await _audio.playWin();
    } else if (_game.result == TicTacToeResult.computerWon) {
      await _audio.playLose();
    }
  }

  void _reset() => setState(() {
        _round++;
        _computerThinking = false;
        _game.reset();
      });

  String get _status => switch (_game.result) {
        TicTacToeResult.playerWon => 'You won! 🎉',
        TicTacToeResult.computerWon => 'Computer wins this one',
        TicTacToeResult.draw => 'It’s a draw',
        TicTacToeResult.playing =>
          _computerThinking ? 'Computer is thinking…' : 'Your turn — you’re X',
      };

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Tic-Tac-Toe',
      muted: _audio.muted,
      onToggleMute: () async {
        await _audio.setMuted(!_audio.muted);
        if (mounted) {
          setState(() {});
        }
      },
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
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
                const SizedBox(height: 28),
                AspectRatio(
                  aspectRatio: 1,
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 9,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) {
                      final mark = _game.board[index];
                      return Semantics(
                        button: true,
                        label: mark.isEmpty ? 'Empty square' : mark,
                        child: Material(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => _play(index),
                            child: Center(
                              child: Text(
                                mark,
                                style: TextStyle(
                                  fontSize: 56,
                                  fontWeight: FontWeight.w900,
                                  color: mark == 'X'
                                      ? const Color(0xFF6C5CE7)
                                      : const Color(0xFFFF7675),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 28),
                FilledButton.icon(
                  onPressed: _reset,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('New game'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
