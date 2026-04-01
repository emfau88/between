import 'signal_profile.dart';

class SignalProfileGuardrails {
  const SignalProfileGuardrails();

  SignalProfile enforce(SignalProfile profile) {
    var next = profile.copyWith(
      attraction: _clamp(profile.attraction),
      emotionalAlignment: _clamp(profile.emotionalAlignment),
      tension: _clamp(profile.tension),
      trustFriction: _clamp(profile.trustFriction),
      futurePull: _clamp(profile.futurePull),
      imbalance: _clamp(profile.imbalance),
    );

    if (next.trustFriction >= 80 && next.tension <= 44) {
      next = next.copyWith(tension: 45 + (next.trustFriction - 80));
    }

    if (next.emotionalAlignment >= 78 && next.trustFriction >= 74) {
      next = next.copyWith(trustFriction: 72);
    }

    if (next.imbalance >= 82 && next.emotionalAlignment >= 76) {
      next = next.copyWith(
        emotionalAlignment: _clamp(61 + ((next.emotionalAlignment - 61) ~/ 2)),
      );
    }

    if (next.futurePull >= 82 && next.imbalance >= 78) {
      next = next.copyWith(
        imbalance: _clamp(64 + ((next.imbalance - 64) ~/ 2)),
      );
    }

    if (next.attraction <= 28 && next.futurePull >= 70) {
      next = next.copyWith(
        futurePull: _clamp(55 + ((next.futurePull - 55) ~/ 3)),
      );
    }

    return next.copyWith(
      tension: _clamp(next.tension),
      trustFriction: _clamp(next.trustFriction),
      futurePull: _clamp(next.futurePull),
      imbalance: _clamp(next.imbalance),
      emotionalAlignment: _clamp(next.emotionalAlignment),
    );
  }

  int _clamp(int value) => value.clamp(0, 100);
}
