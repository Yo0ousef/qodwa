import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/core/widgets/custom_text.dart';
import 'package:qodwaa/features/persons/presentation/utils/parse_content.dart';
import 'package:qodwaa/core/theme/cubit/theme_cubit.dart';
import 'package:qodwaa/core/theme/app_colors.dart';

class StoryCard extends StatelessWidget {
  const StoryCard({super.key, required this.content, required this.title});
  final String title;
  final String content;
  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 4,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: ExpansionTile(
          collapsedIconColor: kLightPrimaryColor,
          iconColor: Colors.white,
          backgroundColor: Colors.black12,
          title: CustomText(text: title),
          children: <Widget>[
            ListTile(
              // title: CustomText(text:details,fontSize: 20,),
              title: RichText(
                text: TextSpan(
                  children: parseContent(content, themeMode: themeMode),
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
