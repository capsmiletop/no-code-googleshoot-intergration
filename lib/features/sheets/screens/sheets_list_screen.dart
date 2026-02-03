import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../services/sheets_service.dart';
import '../providers/sheets_provider.dart';
import '../widgets/sheet_item_card.dart';
import 'sheet_detail_screen.dart';

class SheetsListScreen extends ConsumerStatefulWidget {
  const SheetsListScreen({super.key});

  @override
  ConsumerState<SheetsListScreen> createState() => _SheetsListScreenState();
}

class _SheetsListScreenState extends ConsumerState<SheetsListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(sheetsProvider.notifier).loadSheets();
    });
  }

  @override
  Widget build(BuildContext context) {
    final sheetsState = ref.watch(sheetsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Google Sheets'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(sheetsProvider.notifier).loadSheets();
            },
          ),
        ],
      ),
      body: sheetsState.when(
        data: (sheets) {
          if (sheets.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.table_chart_outlined,
                    size: 64,
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No sheets found',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Connect your Google Sheets to get started',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              await ref.read(sheetsProvider.notifier).loadSheets();
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: sheets.length,
              itemBuilder: (context, index) {
                final sheet = sheets[index];
                return SheetItemCard(
                  sheet: sheet,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => SheetDetailScreen(
                          sheetTitle: sheet.properties?.title ?? 'Sheet ${index + 1}',
                          sheetId: sheet.properties?.sheetId?.toString() ?? '',
                        ),
                      ),
                    );
                  },
                );
              },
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
                'Error loading sheets',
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
                  ref.read(sheetsProvider.notifier).loadSheets();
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

