import 'package:flutter/material.dart';
import 'package:qodwa/providers/person_provider.dart';
class FilterCard extends StatelessWidget {
  const FilterCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Row(
        children: [
          Expanded(
            child: Card(
              child: ListTile(
                title: Column(
                  children: [
                    Icon(Icons.man),
                    Text('رجال'),
                  ],
                ),
                onTap: (){
                },
              ),
              
            ),
          ),
          Expanded(
            child: Card(
              child: ListTile(
                title: Column(
                  children: [
                    Icon(Icons.woman),
                    Text('نساء'),
                  ],
                ),
                onTap: (){},
              ),
            ),
          ),
        ],
      ),
    );
  }
}
