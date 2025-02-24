import 'package:flutter/material.dart';
class FilterCard extends StatelessWidget {
  const FilterCard({super.key, required this.screenContent, required this.selectMalesFunction, required this.selectFemalesFunction, required this.isMaleSelected});
final String screenContent;
final VoidCallback selectMalesFunction;
final VoidCallback selectFemalesFunction;
final bool isMaleSelected ;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Row(
        children: [
          Expanded(
            child: Card(
              color: isMaleSelected ==true?Colors.grey:Colors.white,
              child: ListTile(
                title: Column(
                  children: [
                    Icon(Icons.man),
                    Text('رجال'),
                  ],
                ),
                onTap: selectMalesFunction,
              ),

            ),
          ),
          Expanded(
            child: Card(
              color: isMaleSelected ==false?Colors.grey:Colors.white,
              child: ListTile(
                title: Column(
                  children: [
                    Icon(Icons.woman),
                    Text('نساء'),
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
