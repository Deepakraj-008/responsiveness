import 'package:flutter_riverpod/flutter_riverpod.dart';

enum UIMode { original, adaptive }

final uiModeProvider = StateProvider<UIMode>((_) => UIMode.original);
