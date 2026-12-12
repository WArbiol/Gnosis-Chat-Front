import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gnosis_chat/core/l10n/locale_provider.dart';

class SuggestedQuestion {
  const SuggestedQuestion({
    required this.id,
    required this.question,
    required this.bookName,
    required this.author,
  });

  factory SuggestedQuestion.fromJson(Map<String, dynamic> json) {
    return SuggestedQuestion(
      id: json['id'] as int? ?? 0,
      question: json['question'] as String? ?? '',
      bookName: json['book_name'] as String? ?? '',
      author: json['author'] as String? ?? '',
    );
  }

  final int id;
  final String question;
  final String bookName;
  final String author;
}

String suggestedQuestionsAssetForLocale(String languageCode) {
  return switch (languageCode.toLowerCase()) {
    'es' => 'assets/data/suggested_questions_c1_es.json',
    'en' => 'assets/data/suggested_questions_c1_en.json',
    _ => 'assets/data/suggested_questions_c1.json',
  };
}

final suggestedQuestionsProvider =
    FutureProvider<List<SuggestedQuestion>>((ref) async {
  final languageCode = ref.watch(localeProvider).languageCode;
  final assetPath = suggestedQuestionsAssetForLocale(languageCode);

  Future<List<SuggestedQuestion>> loadAsset(String path) async {
    final jsonString = await rootBundle.loadString(path);
    final data = json.decode(jsonString) as Map<String, dynamic>;
    final list = data['questions'] as List<dynamic>? ?? [];
    return list
        .map((e) => SuggestedQuestion.fromJson(e as Map<String, dynamic>))
        .where((q) => q.question.isNotEmpty)
        .toList();
  }

  try {
    return await loadAsset(assetPath);
  } catch (_) {
    if (assetPath != 'assets/data/suggested_questions_c1.json') {
      try {
        return await loadAsset('assets/data/suggested_questions_c1.json');
      } catch (_) {
        return const [];
      }
    }
    return const [];
  }
});

extension SuggestedQuestionsListX on List<SuggestedQuestion> {
  List<SuggestedQuestion> pickRandom(int count) {
    if (isEmpty) return const [];
    final shuffled = List<SuggestedQuestion>.from(this)..shuffle(Random());
    return shuffled.take(count).toList();
  }
}
