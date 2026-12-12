import 'package:flutter/widgets.dart';
import 'package:gnosis_chat/core/l10n/locale_provider.dart';
import 'package:gnosis_chat/features/subscription/domain/plan_entity.dart';
import 'package:gnosis_chat/l10n/generated/app_localizations.dart';

/// Resolves [AppLocalizations] without a [BuildContext] using the active locale.
AppLocalizations lookupCurrentLocalizations([Locale? localeOverride]) {
  return lookupAppLocalizations(
    localeOverride ?? resolveCurrentEffectiveLocale(),
  );
}

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

extension AppLocalizationsHelpers on AppLocalizations {
  /// Maps a backend SSE agent/phase code to a localized status message.
  String agentStatusLabel(String agentCode) {
    return switch (agentCode) {
      'orchestrator' => agentStatusOrchestrator,
      'researcher' => agentStatusResearcher,
      'critique' => agentStatusCritique,
      'writer' => agentStatusWriter,
      'writer_slow' => agentStatusWriterSlow,
      'judge' => agentStatusJudge,
      'recap' => agentStatusRecap,
      'direct_response' => agentStatusDirectResponse,
      'ask_user' => agentStatusAskUser,
      _ => agentStatusProcessing,
    };
  }

  String planName(PlanType type) {
    return switch (type) {
      PlanType.free => planNameFree,
      PlanType.basic => planNameBasic,
      PlanType.premium => planNamePremium,
    };
  }

  String planBadge(String? plan) {
    return switch (plan) {
      'basic' => planBadgeBasic,
      'premium' => planBadgePremium,
      _ => planBadgeFree,
    };
  }

  String planFullName(String? plan) {
    return plan == 'premium' ? planFullPremium : planFullBasic;
  }
}
