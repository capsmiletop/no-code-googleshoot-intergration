import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../services/sheets_service.dart';
import '../providers/sheet_data_provider.dart';

class SheetDetailScreen extends ConsumerStatefulWidget {
  final String sheetTitle;
  final String sheetId;

  const SheetDetailScreen({
    super.key,
    required this.sheetTitle,
    required this.sheetId,
  });

  @override
  ConsumerState<SheetDetailScreen> createState() => _SheetDetailScreenState();
}

class _SheetDetailScreenState extends ConsumerState<SheetDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(sheetDataProvider(widget.sheetTitle).notifier).loadData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final dataState = ref.watch(sheetDataProvider(widget.sheetTitle));

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.sheetTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(sheetDataProvider(widget.sheetTitle).notifier).loadData();
            },
          ),
        ],
      ),
      body: dataState.when(
        data: (data) {
          if (data.isEmpty) {
            return const Center(
              child: Text('No data available'),
            );
          }

          // First row as headers
          final headers = data.first.keys.toList();
          final rows = data.skip(1).toList();

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              child: DataTable(
                columns: headers.map((header) {
                  return DataColumn(
                    label: Text(
                      header,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  );
                }).toList(),
                rows: rows.map((row) {
                  return DataRow(
                    cells: headers.map((header) {
                      return DataCell(
                        Text(row[header] ?? ''),
                      );
                    }).toList(),
                  );
                }).toList(),
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                'Error loading data',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.read(sheetDataProvider(widget.sheetTitle).notifier).loadData();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

