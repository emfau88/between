import 'app_language.dart';
import 'sub_pattern.dart';
import 'template_keys.dart';
import 'template_repository.dart';

// Legacy compatibility layer.
// All content is now loaded from assets/templates_de.json and assets/templates_en.json.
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

  static List<String> teaserTension(SubPattern pattern, AppLanguage language) =>
      _repo.getForPattern(TemplateKeys.teaserTension, pattern, language);

  static List<String> teaserPotential(SubPattern pattern, AppLanguage language) =>
      _repo.getForPattern(TemplateKeys.teaserPotential, pattern, language);

  static List<String> teaserLockedHook(SubPattern pattern, AppLanguage language) =>
      _repo.getForPattern(TemplateKeys.teaserLockedHook, pattern, language);

  static List<String> coreDynamic(SubPattern pattern, AppLanguage language) =>
      _repo.getForPattern(TemplateKeys.coreDynamic, pattern, language);

  static List<String> attraction(SubPattern pattern, AppLanguage language) =>
      _repo.getForPattern(TemplateKeys.attraction, pattern, language);

  static List<String> friction(SubPattern pattern, AppLanguage language) =>
      _repo.getForPattern(TemplateKeys.friction, pattern, language);

  static List<String> imbalance(SubPattern pattern, AppLanguage language) =>
      _repo.getForPattern(TemplateKeys.imbalance, pattern, language);

  static List<String> timing(SubPattern pattern, AppLanguage language) =>
      _repo.getForPattern(TemplateKeys.timing, pattern, language);

  static List<String> contradiction(SubPattern pattern, AppLanguage language) =>
      _repo.getForPattern(TemplateKeys.contradiction, pattern, language);

  static List<String> guidance(SubPattern pattern, AppLanguage language) =>
      _repo.getForPattern(TemplateKeys.guidance, pattern, language);

  static List<String> summary(SubPattern pattern, AppLanguage language) =>
      _repo.getForPattern(TemplateKeys.summary, pattern, language);

  static List<String> getForPattern(
    String mapName,
    SubPattern pattern,
    AppLanguage language,
  ) =>
      _repo.getForPattern(mapName, pattern, language);
}
