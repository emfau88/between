import '../../../scanner/domain/relationship_type.dart';
import 'app_language.dart';
import 'sub_pattern.dart';
import 'template_keys.dart';
import 'template_repository.dart';

// Legacy compatibility layer.
// All content is loaded from assets/templates_<de|en|fa>.json.
// This class delegates to TemplateRepository.

typedef LanguagePool = Map<AppLanguage, List<String>>;

class DeterministicTemplateLibrary {
  const DeterministicTemplateLibrary._();

  static final _repo = TemplateRepository.instance;

  static List<String> headlines(AppLanguage language) =>
      _repo.get(TemplateKeys.teaserHeadlines, language);

  static List<String> crushHeadlines(AppLanguage language) =>
      _repo.get(TemplateKeys.crushTeaserHeadlines, language);

  static List<String> breakupHeadlines(AppLanguage language) =>
      _repo.get(TemplateKeys.breakupTeaserHeadlines, language);

  static List<String> teaserTension(
    SubPattern pattern,
    AppLanguage language, {
    RelationshipType? relationshipType,
  }) => _repo.getForPattern(
    TemplateKeys.teaserTension,
    pattern,
    language,
    relationshipType: relationshipType,
  );

  static List<String> teaserPotential(
    SubPattern pattern,
    AppLanguage language, {
    RelationshipType? relationshipType,
  }) => _repo.getForPattern(
    TemplateKeys.teaserPotential,
    pattern,
    language,
    relationshipType: relationshipType,
  );

  static List<String> teaserLockedHook(
    SubPattern pattern,
    AppLanguage language, {
    RelationshipType? relationshipType,
  }) => _repo.getForPattern(
    TemplateKeys.teaserLockedHook,
    pattern,
    language,
    relationshipType: relationshipType,
  );

  static List<String> coreDynamic(
    SubPattern pattern,
    AppLanguage language, {
    RelationshipType? relationshipType,
  }) => _repo.getForPattern(
    TemplateKeys.coreDynamic,
    pattern,
    language,
    relationshipType: relationshipType,
  );

  static List<String> attraction(
    SubPattern pattern,
    AppLanguage language, {
    RelationshipType? relationshipType,
  }) => _repo.getForPattern(
    TemplateKeys.attraction,
    pattern,
    language,
    relationshipType: relationshipType,
  );

  static List<String> friction(
    SubPattern pattern,
    AppLanguage language, {
    RelationshipType? relationshipType,
  }) => _repo.getForPattern(
    TemplateKeys.friction,
    pattern,
    language,
    relationshipType: relationshipType,
  );

  static List<String> imbalance(
    SubPattern pattern,
    AppLanguage language, {
    RelationshipType? relationshipType,
  }) => _repo.getForPattern(
    TemplateKeys.imbalance,
    pattern,
    language,
    relationshipType: relationshipType,
  );

  static List<String> timing(
    SubPattern pattern,
    AppLanguage language, {
    RelationshipType? relationshipType,
  }) => _repo.getForPattern(
    TemplateKeys.timing,
    pattern,
    language,
    relationshipType: relationshipType,
  );

  static List<String> contradiction(
    SubPattern pattern,
    AppLanguage language, {
    RelationshipType? relationshipType,
  }) => _repo.getForPattern(
    TemplateKeys.contradiction,
    pattern,
    language,
    relationshipType: relationshipType,
  );

  static List<String> guidance(
    SubPattern pattern,
    AppLanguage language, {
    RelationshipType? relationshipType,
  }) => _repo.getForPattern(
    TemplateKeys.guidance,
    pattern,
    language,
    relationshipType: relationshipType,
  );

  static List<String> summary(
    SubPattern pattern,
    AppLanguage language, {
    RelationshipType? relationshipType,
  }) => _repo.getForPattern(
    TemplateKeys.summary,
    pattern,
    language,
    relationshipType: relationshipType,
  );

  static List<String> freeInsight(
    SubPattern pattern,
    AppLanguage language, {
    RelationshipType? relationshipType,
  }) => _repo.getForPattern(
    TemplateKeys.freeInsight,
    pattern,
    language,
    relationshipType: relationshipType,
  );

  static List<String> getForPattern(
    String mapName,
    SubPattern pattern,
    AppLanguage language, {
    RelationshipType? relationshipType,
  }) => _repo.getForPattern(
    mapName,
    pattern,
    language,
    relationshipType: relationshipType,
  );
}
