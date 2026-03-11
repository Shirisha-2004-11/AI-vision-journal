import '../models/journal_model.dart';
import '../services/api_service.dart';

/// 🗄️ Journal Repository
class JournalRepository {
  final ApiService _apiService;

  JournalRepository(this._apiService);

  Future<List<JournalModel>> getJournals({int page = 1}) async {
    try {
      final response = await _apiService.getJournals(page: page);
      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        final list = data['journals'] as List;
        return list
            .map((j) => JournalModel.fromJson(j as Map<String, dynamic>))
            .toList();
      }
      // Return dummy data for now
      return JournalModel.dummyList;
    } catch (_) {
      return JournalModel.dummyList;
    }
  }

  Future<bool> createJournal(JournalModel journal) async {
    try {
      final response = await _apiService.createJournal(journal.toJson());
      return response.statusCode == 201;
    } catch (_) {
      return false;
    }
  }

  Future<bool> deleteJournal(String id) async {
    try {
      final response = await _apiService.deleteJournal(id);
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  Future<String?> analyzeMood(String text) async {
    try {
      final response = await _apiService.analyzeMood(text);
      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        return data['mood'] as String?;
      }
      return null;
    } catch (_) {
      return null;
    }
  }
}
