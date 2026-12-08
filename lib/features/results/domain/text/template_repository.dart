import 'dart:convert';

import 'package:flutter/services.dart';

import '../../../scanner/domain/relationship_type.dart';
import 'app_language.dart';
import 'sub_pattern.dart';

class TemplateRepository {
  TemplateRepository._();

  static TemplateRepository? _instance;
  static TemplateRepository get instance {
    _instance ??= TemplateRepository._();
    return _instance!;
  }

  final Map<AppLanguage, Map<String, dynamic>> _maps = {};
  bool _loaded = false;

  Future<void> load() async {
    if (_loaded) return;
    for (final language in AppLanguage.values) {
      final raw = await rootBundle.loadString(
        'assets/templates_${language.code}.json',
      );
      _maps[language] = json.decode(raw) as Map<String, dynamic>;
    }
    _loaded = true;
  }

  bool has(String key, AppLanguage language) {
    final map = _maps[language];
    return map != null && map[key] is List && (map[key] as List).isNotEmpty;
  }

  List<String> get(String key, AppLanguage language) {
    final map = _maps[language];
    assert(map != null, 'TemplateRepository not loaded. Call load() first.');
    final value = map![key];
    assert(value != null, 'Missing template key: $key ($language)');
    return List<String>.from(value as List);
  }

  List<String> getHeadlines(String key, AppLanguage language) {
    return get(key, language);
  }

  /// Sucht zuerst `<abschnitt>_<muster>_<typ>` (Text nur für einen
  /// Beziehungstyp), dann `<abschnitt>_<muster>`. So kann ein Muster, das
  /// mehrere Typen teilen, für einen Typ eigene Texte bekommen.
  List<String> getForPattern(
    String mapName,
    SubPattern pattern,
    AppLanguage language, {
    RelationshipType? relationshipType,
  }) {
    final type = templateTypeFor(relationshipType);
    if (type != null) {
      final typeKey = '${mapName}_${pattern.name}_${type.name}';
      if (has(typeKey, language)) {
        return get(typeKey, language);
      }
    }
    return get('${mapName}_${pattern.name}', language);
  }
}

/// Dating teilt sich die Texte mit Kennenlernen.
RelationshipType? templateTypeFor(RelationshipType? type) {
  if (type == RelationshipType.dating) return RelationshipType.talkingStage;
  return type;
}
