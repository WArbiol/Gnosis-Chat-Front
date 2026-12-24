import 'package:flutter/widgets.dart';
import 'package:gnosis_chat/features/chat/domain/message_entity.dart';

/// Canonical inline citation marker emitted by the backend (`inline-v1`): `[[cite:1]]`.
final RegExp inlineCitationRegExp = RegExp(r'\[\[cite:(\d+)\]\]');

/// Matches a trailing incomplete inline citation marker while tokens are still streaming
/// (e.g. `[`, `[[`, `[[cite`, `[[cite:`, `[[cite:1`, `[[cite:1]`).
final RegExp incompleteStreamingCitationRegExp = RegExp(
  r'\[\[(?:cite(?::[\d,\s;]*)?\]?)?$',
  caseSensitive: false,
);

/// Moves punctuation placed right after inline citation token(s) to before them
/// (e.g. `estado atual [[cite:1]] [[cite:2]].` -> `estado atual. [[cite:1]] [[cite:2]]`).
final RegExp _punctuationAfterCitationRegExp = RegExp(
  r'(?<![.!?;:,(\s])[ \t]*((?:\[\[cite:\d+\]\][ \t]*)+)([.!?;:,])',
);

String normalizeInlineCitationPunctuation(String content) {
  if (!content.contains('[[cite:')) return content;
  return content.replaceAllMapped(_punctuationAfterCitationRegExp, (match) {
    final cites = (match.group(1) ?? '').replaceAll(RegExp(r'[ \t]+'), ' ').trim();
    final punct = match.group(2) ?? '';
    return '$punct $cites';
  });
}

/// Resolves a 1-based inline citation index against [citations].
CitationEntity? resolveCitation(int oneBasedIndex, List<CitationEntity> citations) {
  final idx = oneBasedIndex - 1;
  if (idx < 0 || idx >= citations.length) return null;
  return citations[idx];
}

/// Returns true if [content] contains at least one valid `[[cite:N]]` marker
/// that resolves to an item in [citations].
bool hasResolvedInlineCitations(String content, List<CitationEntity> citations) {
  if (citations.isEmpty || !content.contains('[[cite:')) return false;
  for (final match in inlineCitationRegExp.allMatches(content)) {
    final idx = int.tryParse(match.group(1) ?? '');
    if (idx != null && resolveCitation(idx, citations) != null) {
      return true;
    }
  }
  return false;
}

/// Hides a trailing partial `[[cite:...` marker mid-stream so raw syntax never flashes.
String stripIncompleteStreamingCitation(String content) {
  if (!content.contains('[[')) return content;
  return content.replaceFirst(incompleteStreamingCitationRegExp, '');
}

/// Converts inline `[[cite:N]]` tokens into readable `[Book Title, p. X]` references
/// for clipboard copy and exported PDFs. Out-of-range markers are cleanly stripped.
String formatInlineCitationsAsText(
  String content,
  List<CitationEntity> citations,
) {
  if (!content.contains('[[cite:')) return content;
  var resolved = content.replaceAllMapped(inlineCitationRegExp, (match) {
    final idx = int.tryParse(match.group(1) ?? '');
    final cit = idx != null ? resolveCitation(idx, citations) : null;
    if (cit == null) return '';
    return '[${cit.pdfName}, p. ${cit.page}]';
  });
  resolved = resolved.replaceAllMapped(
    RegExp(r'[ \t]+([,.;:?!\)])'),
    (m) => m.group(1) ?? '',
  );
  resolved = resolved.replaceAll(RegExp(r'[ \t]{2,}'), ' ');
  return resolved;
}

/// Truncates a book title safely using Unicode grapheme clusters (handles NFD diacritics)
/// for compact inline pill display. Never mutate `CitationEntity.pdfName` directly,
/// because `/pdfs/url` requires an exact `book_name` match.
String formatInlinePillTitle(String pdfName, {int maxChars = 22}) {
  var display = pdfName.trim();
  // Strip trailing language tags like "(PT)" or "(ES)" if present
  display = display.replaceAll(RegExp(r'\s*\((?:PT|ES|EN)\)\s*$', caseSensitive: false), '');
  display = display.replaceAll(RegExp(r'\s+'), ' ').trim();
  if (display.isEmpty) return pdfName;

  final chars = display.characters;
  if (chars.length <= maxChars) return display;
  return '${chars.take(maxChars - 1).toString().trimRight()}…';
}

/// Produces a lightweight signature of [citations] so `MarkdownBody` rebuilds
/// whenever citation metadata (e.g. lazily fetched snippet or refreshed IDs) changes.
String citationsSignature(List<CitationEntity> citations) {
  if (citations.isEmpty) return '0';
  final buffer = StringBuffer('${citations.length}:');
  for (final c in citations) {
    buffer
      ..write(c.id)
      ..write('|')
      ..write(c.pdfName)
      ..write('|')
      ..write(c.page)
      ..write('|')
      ..write(c.snippet.length)
      ..write(';');
  }
  return buffer.toString();
}
