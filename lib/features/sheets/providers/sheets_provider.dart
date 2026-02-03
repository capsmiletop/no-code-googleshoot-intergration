import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:googleapis/sheets/v4.dart' as sheets;
import '../../../services/sheets_service.dart';

final sheetsServiceProvider = Provider<SheetsService>((ref) {
  return SheetsService();
});

final sheetsProvider = StateNotifierProvider<SheetsNotifier, AsyncValue<List<sheets.Sheet>>>((ref) {
  return SheetsNotifier(ref.read(sheetsServiceProvider));
});

class SheetsNotifier extends StateNotifier<AsyncValue<List<sheets.Sheet>>> {
  final SheetsService _sheetsService;

  SheetsNotifier(this._sheetsService) : super(const AsyncValue.loading()) {
    loadSheets();
  }

  Future<void> loadSheets() async {
    state = const AsyncValue.loading();
    try {
      final sheetsList = await _sheetsService.getSheets();
      state = AsyncValue.data(sheetsList);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

final sheetDataProvider = StateNotifierProvider.family<SheetDataNotifier, AsyncValue<List<Map<String, String>>>, String>((ref, sheetName) {
  return SheetDataNotifier(ref.read(sheetsServiceProvider), sheetName);
});

class SheetDataNotifier extends StateNotifier<AsyncValue<List<Map<String, String>>>> {
  final SheetsService _sheetsService;
  final String _sheetName;

  SheetDataNotifier(this._sheetsService, this._sheetName) : super(const AsyncValue.loading()) {
    loadData();
  }

  Future<void> loadData() async {
    state = const AsyncValue.loading();
    try {
      final data = await _sheetsService.getDataAsMaps(sheetName: _sheetName);
      state = AsyncValue.data(data);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

