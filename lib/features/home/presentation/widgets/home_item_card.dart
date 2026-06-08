import 'package:flutter/material.dart';

import '../../domain/entities/home_item.dart';

class HomeItemCard extends StatelessWidget {
  const HomeItemCard({super.key, required this.item});

  final HomeItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Text(
            '${item.id}',
            style: TextStyle(color: theme.colorScheme.onPrimaryContainer),
          ),
        ),
        title: Text(item.title),
        subtitle: Text(item.subtitle),
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
