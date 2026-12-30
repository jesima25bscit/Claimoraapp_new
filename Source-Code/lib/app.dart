import 'package:flutter/material.dart';

import 'state/app_state.dart';
import 'theme/app_theme.dart';
import 'widgets/app_shell.dart';

class ClaimoraApp extends StatefulWidget {
  const ClaimoraApp({super.key, this.state});

  final AppState? state;

  @override
  State<ClaimoraApp> createState() => _ClaimoraAppState();
}

class _ClaimoraAppState extends State<ClaimoraApp> {
  late final AppState _state = widget.state ?? AppState();
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    if (!_state.isReady) {
      _state.initialize();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _state,
      builder: (BuildContext context, Widget? child) {
        return MaterialApp(
          title: 'Claimora',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: ThemeMode.system,
          home: AppShell(
            state: _state,
            selectedIndex: _selectedIndex,
            onSelect: (int index) => setState(() => _selectedIndex = index),
          ),
        );
      },
    );
  }
}
