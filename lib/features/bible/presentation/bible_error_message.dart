import '../../../generated/l10n/app_localizations.dart';
import '../data/repositories/bible_repository.dart';

String bibleErrorMessage(
  AppLocalizations l10n,
  Object error, {
  required String fallback,
}) {
  if (error is BibleAssetsUnavailableException) {
    return l10n.bibleAssetsUnavailable(error.translationId);
  }
  return '$fallback\n$error';
}
