import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:qodwa/providers/theme_provider.dart';
import 'package:qodwa/screens/options_screen.dart';
import 'package:qodwa/values/constants.dart';

class BrowsingScreenBody extends ConsumerWidget {
  const BrowsingScreenBody({
    super.key,
    required this.list,
  });

  final List<Person> list;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        childCount: list.length,
        (context, index) {
          return Card(
            child: ListTile(
              title: Center(
                child: Text(
                  list[index].nickname,
                  style: TextStyle(
                    color: themeMode == ThemeMode.light
                        ? kLightPrimaryColor
                        : kDarkSecondaryColor,
                  ),
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OptionsScreen(
                      person: list[index],
                    ),
                  ),
                );
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => DetailsScreen(
                //       person: list[index],
                //       // personProvider
                //       //     .personsList[index],
                //     ),
                //   ),
                // );
              },
            ),
          );
        },
      ),
    );
  }
}
