import 'package:supabase_flutter/supabase_flutter.dart';

/// Singleton wrapper around the Supabase client.
///
/// Call [SupabaseService.initialize] once in [main] before [runApp].
/// Access the client anywhere via [SupabaseService.client].
class SupabaseService {
  SupabaseService._();

  // ─── 🔑 Replace these two values with your project credentials ───────────
  // Found in: Supabase Dashboard → Project Settings → API
  static const String _supabaseUrl = 'https://zhsakgjdowcrfbxoaaaq.supabase.co';
  static const String _supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inpoc2FrZ2pkb3djcmZieG9hYWFxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzQ5NzEyMTUsImV4cCI6MjA5MDU0NzIxNX0.tvo8l_Jqg6Mt5uAg43WHe_mFQhsUSbpezh7kZPjZSRA';
  // ─────────────────────────────────────────────────────────────────────────

  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: _supabaseUrl,
      publishableKey: _supabaseAnonKey,
    );
  }
}
