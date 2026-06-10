import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/storage_keys.dart';
import '../models/task_response_model.dart';

abstract class TaskLocalDatasource {
  Future<void> cacheTasks({
    required int page,
    required int limit,
    required String search,
    required TaskResponseModel response,
  });

  Future<TaskResponseModel?> getCachedTasks({
    required int page,
    required int limit,
    required String search,
  });

  Future<void> clearTaskCache();
}

class TaskLocalDatasourceImpl implements TaskLocalDatasource {
  const TaskLocalDatasourceImpl(this._prefs);

  final SharedPreferences _prefs;

  String _cacheKey({
    required int page,
    required int limit,
    required String search,
  }) {
    final normalizedSearch = search.trim().toLowerCase();

    return '${StorageKeys.tasksCachePrefix}_page_${page}_limit_${limit}_search_$normalizedSearch';
  }

  @override
  Future<void> cacheTasks({
    required int page,
    required int limit,
    required String search,
    required TaskResponseModel response,
  }) async {
    final key = _cacheKey(page: page, limit: limit, search: search);

    final encodedData = jsonEncode(response.toJson());

    await _prefs.setString(key, encodedData);
  }

  @override
  Future<TaskResponseModel?> getCachedTasks({
    required int page,
    required int limit,
    required String search,
  }) async {
    final key = _cacheKey(page: page, limit: limit, search: search);

    final cachedData = _prefs.getString(key);

    if (cachedData == null || cachedData.isEmpty) {
      return null;
    }

    final decodedData = jsonDecode(cachedData);

    if (decodedData is! Map<String, dynamic>) {
      return null;
    }

    return TaskResponseModel.fromJson(decodedData, isFromCache: true);
  }

  @override
  Future<void> clearTaskCache() async {
    final keys = _prefs.getKeys();

    for (final key in keys) {
      if (key.startsWith(StorageKeys.tasksCachePrefix)) {
        await _prefs.remove(key);
      }
    }
  }
}
