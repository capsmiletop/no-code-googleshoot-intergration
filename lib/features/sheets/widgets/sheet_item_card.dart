import 'package:flutter/material.dart';
import 'package:googleapis/sheets/v4.dart' as sheets;

class SheetItemCard extends StatelessWidget {
  final sheets.Sheet sheet;
  final VoidCallback onTap;

  const SheetItemCard({
    super.key,
    required this.sheet,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final title = sheet.properties?.title ?? 'Untitled Sheet';
    final rowCount = sheet.properties?.gridProperties?.rowCount ?? 0;
    final columnCount = sheet.properties?.gridProperties?.columnCount ?? 0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.table_chart,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        subtitle: Text(
          '$rowCount rows × $columnCount columns',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        trailing: Icon(
          Icons.chevron_right,
          color: Theme.of(context).colorScheme.primary,
        ),
        onTap: onTap,
      ),
    );
  }
}

