// ignore_for_file: constant_identifier_names

/// Muster, nach denen die Textbausteine ausgewählt werden.
///
/// Die Namen sind Teil der Schlüssel in `assets/templates_*.json`
/// (`<abschnitt>_<muster>`) und dürfen nicht umbenannt werden, ohne die
/// Texte mitzuziehen. Wann welches Muster greift, steht im
/// [SubPatternDetector]; die Verteilung sichert
/// `test/features/results/domain/sub_pattern_distribution_test.dart`.
enum SubPattern {
  reactive_interest,
  inconsistent_warmth,
  emotional_openness_no_action,
  projection_bias,
  silent_drift,
  generic_misalignment,
  abandoned,
  mutual_dissolution,
  high_tension_relationship,

  // Schwarm
  crush_from_afar,
  crush_no_echo,
  crush_open_signals,
  crush_self_block,

  // Kennenlernen / Dating
  stalled_momentum,
  slow_but_real,

  // Situationship
  own_hesitation,
  they_lead,
  stay_out_of_fear,
  one_sided_investment,
  mutual_avoidance,

  // Ex
  letting_go,

  // Beziehung
  one_changed,
  stable_with_question,
  working_through_it,
}
