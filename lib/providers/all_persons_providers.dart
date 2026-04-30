import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/providers/sa7aba_provider.dart';
import 'package:qodwa/providers/sa7abiat_provider.dart';
import 'package:qodwa/providers/tab3een_provider.dart';
import 'package:qodwa/providers/tabe3at_provider.dart';

// Global providers to ensure state persistence across screens
final sa7abaProvider = ChangeNotifierProvider((ref) => Sa7abaProvider());
final sa7abiatProvider = ChangeNotifierProvider((ref) => Sa7abiatProvider());
final tab3eenProvider = ChangeNotifierProvider((ref) => Tab3eenProvider());
final tabe3atProvider = ChangeNotifierProvider((ref) => Tabe3atProvider());
