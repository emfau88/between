import 'signal_profile.dart';

/// Komposit-Scores der Hero-Ringe; auch History-Verlauf nutzt diese Formeln.
int attractionCompositeScore(SignalProfile profile) =>
    ((profile.attraction * 1.4 +
                profile.emotionalAlignment * 1.2 +
                profile.futurePull * 1.1) /
            3.7)
        .round()
        .clamp(0, 100);

int frictionCompositeScore(SignalProfile profile) =>
    ((profile.tension * 1.3 +
                profile.trustFriction * 1.1 +
                profile.imbalance * 1.2) /
            3.6)
        .round()
        .clamp(0, 100);
