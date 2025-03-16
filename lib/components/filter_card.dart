import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/providers/theme_provider.dart';
import 'package:qodwa/values/constants.dart';

class FilterCard extends ConsumerWidget {
  const FilterCard({
    super.key,
    required this.screenContent,
    required this.selectMalesFunction,
    required this.selectFemalesFunction,
    required this.isMaleSelected,
  });

  final String screenContent;
  final VoidCallback selectMalesFunction;
  final VoidCallback selectFemalesFunction;
  final bool isMaleSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return SliverToBoxAdapter(
      child: Row(
        children: [
          Expanded(
            child: Card(
              color: isMaleSelected == true ? Colors.grey : Colors.white,
              child: ListTile(
                title: Column(
                  children: [
                    Icon(
                      Icons.man,
                      color: themeMode == ThemeMode.light?kLightPrimaryColor:kDarkPrimaryColor,
                    ),
                    Text(
                      'رجال',
                      style: TextStyle(
                        color: themeMode == ThemeMode.light?kLightPrimaryColor:kDarkPrimaryColor,
                      ),
                    ),
                  ],
                ),
                onTap: selectMalesFunction,
              ),
            ),
          ),
          Expanded(
            child: Card(
              color: isMaleSelected == false ? Colors.grey : Colors.white,
              child: ListTile(
                title: Column(
                  children: [
                    Icon(Icons.woman,
                      color: themeMode == ThemeMode.light?kLightPrimaryColor:kDarkPrimaryColor,),
                    Text('نساء', style: TextStyle(
                      color: themeMode == ThemeMode.light?kLightPrimaryColor:kDarkPrimaryColor,
                    ),),
                  ],
                ),
                onTap: selectFemalesFunction,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
