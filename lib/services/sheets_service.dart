import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:googleapis/sheets/v4.dart' as sheets;
import 'package:googleapis_auth/auth_io.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../core/constants/app_constants.dart';

class SheetsService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  sheets.SheetsApi? _sheetsApi;
  String? _spreadsheetId;

  SheetsService() {
    _spreadsheetId = AppConstants.defaultSpreadsheetId;
  }

  // Initialize with credentials
  Future<void> initialize({
    required String accessToken,
    String? spreadsheetId,
  }) async {
    try {
      final authClient = authenticatedClient(
        http.Client(),
        AccessCredentials(
          AccessToken('Bearer', accessToken, DateTime.now().add(const Duration(hours: 1))),
          null,
          [AppConstants.sheetsApiScope],
        ),
      );

      _sheetsApi = sheets.SheetsApi(authClient);
      if (spreadsheetId != null) {
        _spreadsheetId = spreadsheetId;
      }

      await _storage.write(key: AppConstants.keyAccessToken, value: accessToken);
    } catch (e) {
      throw 'Failed to initialize Sheets API: $e';
    }
  }

  // Get all sheets in the spreadsheet
  Future<List<sheets.Sheet>> getSheets() async {
    if (_sheetsApi == null || _spreadsheetId == null) {
      throw 'Sheets API not initialized';
    }

    try {
      final spreadsheet = await _sheetsApi!.spreadsheets.get(_spreadsheetId!);
      return spreadsheet.sheets ?? [];
    } catch (e) {
      throw 'Failed to get sheets: $e';
    }
  }

  // Get data from a specific range
  Future<List<List<String>>> getRangeData({
    required String sheetName,
    String range = 'A:Z',
  }) async {
    if (_sheetsApi == null || _spreadsheetId == null) {
      throw 'Sheets API not initialized';
    }

    try {
      final fullRange = '$sheetName!$range';
      final response = await _sheetsApi!.spreadsheets.values.get(
        _spreadsheetId!,
        fullRange,
      );

      final values = response.values;
      if (values == null || values.isEmpty) {
        return [];
      }

      return values.map((row) {
        return row.map((cell) => cell.toString()).toList();
      }).toList();
    } catch (e) {
      throw 'Failed to get range data: $e';
    }
  }

  // Get data as list of maps (first row as headers)
  Future<List<Map<String, String>>> getDataAsMaps({
    required String sheetName,
    String range = 'A:Z',
  }) async {
    final rows = await getRangeData(sheetName: sheetName, range: range);
    if (rows.isEmpty) return [];

    final headers = rows.first;
    final dataRows = rows.skip(1).toList();

    return dataRows.map((row) {
      final map = <String, String>{};
      for (int i = 0; i < headers.length; i++) {
        map[headers[i]] = i < row.length ? row[i] : '';
      }
      return map;
    }).toList();
  }

  // Append a new row
  Future<void> appendRow({
    required String sheetName,
    required List<String> values,
  }) async {
    if (_sheetsApi == null || _spreadsheetId == null) {
      throw 'Sheets API not initialized';
    }

    try {
      final valueRange = sheets.ValueRange(
        values: [values],
      );

      await _sheetsApi!.spreadsheets.values.append(
        valueRange,
        _spreadsheetId!,
        '$sheetName!A:Z',
        valueInputOption: 'USER_ENTERED',
      );
    } catch (e) {
      throw 'Failed to append row: $e';
    }
  }

  // Update a specific cell
  Future<void> updateCell({
    required String sheetName,
    required String cell,
    required String value,
  }) async {
    if (_sheetsApi == null || _spreadsheetId == null) {
      throw 'Sheets API not initialized';
    }

    try {
      final valueRange = sheets.ValueRange(
        values: [[value]],
      );

      await _sheetsApi!.spreadsheets.values.update(
        valueRange,
        _spreadsheetId!,
        '$sheetName!$cell',
        valueInputOption: 'USER_ENTERED',
      );
    } catch (e) {
      throw 'Failed to update cell: $e';
    }
  }

  // Listen to changes (polling method - for real-time updates)
  Stream<List<Map<String, String>>> watchSheetData({
    required String sheetName,
    Duration interval = const Duration(seconds: 5),
  }) async* {
    while (true) {
      try {
        final data = await getDataAsMaps(sheetName: sheetName);
        yield data;
        await Future.delayed(interval);
      } catch (e) {
        print('Error watching sheet data: $e');
        await Future.delayed(interval);
      }
    }
  }
}

