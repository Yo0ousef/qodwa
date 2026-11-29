import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/features/persons/domain/entities/person.dart';
import 'package:qodwaa/features/persons/presentation/widgets/premium_person_card.dart';
import 'package:qodwaa/core/theme/cubit/theme_cubit.dart';
import 'package:qodwaa/app/custom_route.dart';
import 'package:qodwaa/features/persons/presentation/screens/options_screen.dart';

class BrowsingScreenBody extends StatelessWidget {
  const BrowsingScreenBody({
    super.key,
    required this.list,
  });

  final List<Person> list;

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;
    final isDark = themeMode == ThemeMode.dark;

    return SliverPadding(
      padding: const EdgeInsets.only(bottom: 20),
      sliver: SliverList.builder(
        itemCount: list.length,
        itemBuilder: (context, index) {
          return PremiumPersonCard(
            person: list[index],
            isDark: isDark,
            onTap: () {
              Navigator.push(
                context,
                FadePageRoute(
                  page: OptionsScreen(
                    person: list[index],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
