import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/provider_model.dart';

class ProviderService {
  static const String _dataPath = 'assets/data/raahdan_dataset.json';

  Future<List<ProviderModel>> loadAllProviders() async {
    final raw = await rootBundle.loadString(_dataPath);
    final Map<String, dynamic> jsonMap = json.decode(raw);

    List<ProviderModel> providers = [];

    jsonMap.forEach((category, list) {
      if (list is List) {
        for (var item in list) {
          providers.add(ProviderModel.fromJson(item));
        }
      }
    });

    return providers;
  }

  Future<List<ProviderModel>> loadByCategory(String category) async {
    final raw = await rootBundle.loadString(_dataPath);
    final Map<String, dynamic> jsonMap = json.decode(raw);

    final list = jsonMap[category];

    if (list == null || list is! List) return [];

    return list.map((e) => ProviderModel.fromJson(e)).toList();
  }

  Future<List<ProviderModel>> search(String query) async {
    final all = await loadAllProviders();

    if (query.trim().isEmpty) return all;

    final lower = query.toLowerCase();

    return all.where((p) {
      return p.fullName.toLowerCase().contains(lower) ||
          p.serviceCategory.toLowerCase().contains(lower) ||
          p.city.toLowerCase().contains(lower);
    }).toList();
  }
}