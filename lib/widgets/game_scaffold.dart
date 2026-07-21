import 'package:flutter/material.dart';

class GameScaffold extends StatelessWidget {
  const GameScaffold({
    required this.title,
    required this.muted,
    required this.onToggleMute,
    required this.child,
    super.key,
  });

  final String title;
  final bool muted;
  final VoidCallback onToggleMute;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
            tooltip: muted ? 'Turn sound on' : 'Mute sound',
            onPressed: onToggleMute,
            icon: Icon(muted ? Icons.volume_off_rounded : Icons.volume_up_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(child: child),
    );
  }
}
