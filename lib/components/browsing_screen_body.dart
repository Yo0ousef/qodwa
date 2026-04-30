import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:qodwa/components/premium_person_card.dart';
import 'package:qodwa/providers/theme_provider.dart';
import 'package:qodwa/screens/options_screen.dart';

class BrowsingScreenBody extends ConsumerWidget {
  const BrowsingScreenBody({
    super.key,
    required this.list,
  });

  final List<Person> list;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return SliverPadding(
      padding: const EdgeInsets.only(bottom: 20),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          childCount: list.length,
          (context, index) {
            return PremiumPersonCard(
              person: list[index],
              isDark: isDark,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OptionsScreen(
                      person: list[index],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

