import 'dart:convert';

import 'package:flutter/services.dart';

import 'app_language.dart';
import 'sub_pattern.dart';

class TemplateRepository {
  TemplateRepository._();

  static TemplateRepository? _instance;
  static TemplateRepository get instance {
    _instance ??= TemplateRepository._();
    return _instance!;
  }

  Map<String, dynamic>? _de;
  Map<String, dynamic>? _en;
  bool _loaded = false;

  Future<void> load() async {
    if (_loaded) return;
    final deRaw = await rootBundle.loadString('assets/templates_de.json');
    final enRaw = await rootBundle.loadString('assets/templates_en.json');
    _de = json.decode(deRaw) as Map<String, dynamic>;
    _en = json.decode(enRaw) as Map<String, dynamic>;
    _loaded = true;
  }

  bool has(String key, AppLanguage language) {
    final map = language == AppLanguage.de ? _de : _en;
    return map != null && map[key] is List && (map[key] as List).isNotEmpty;
  }

  List<String> get(String key, AppLanguage language) {
    final map = language == AppLanguage.de ? _de : _en;
    assert(map != null, 'TemplateRepository not loaded. Call load() first.');
    final value = map![key];
    assert(value != null, 'Missing template key: $key ($language)');
    return List<String>.from(value as List);
  }

  List<String> getHeadlines(String key, AppLanguage language) {
    return get(key, language);
  }

  List<String> getForPattern(
    String mapName,
    SubPattern pattern,
    AppLanguage language,
  ) {
    final key = '${mapName}_${pattern.name}';
    return get(key, language);
  }
}
