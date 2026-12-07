import 'package:cube_mentor/core/cube/cube_move.dart';
import 'package:cube_mentor/core/l10n/generated/app_localizations.dart';
import 'package:cube_mentor/features/academy/model/algorithms.dart';
import 'package:cube_mentor/features/academy/model/cue_text.dart';
import 'package:cube_mentor/features/academy/model/lesson_algorithms.dart';
import 'package:cube_mentor/features/academy/model/lesson_catalog.dart';
import 'package:cube_mentor/features/academy/model/move_chunks.dart';
import 'package:cube_mentor/features/academy/widgets/lesson_coach.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The beats of [moves] as strings ("R U R' U'|R' F R2 U'").
String _beats(String moves) {
  final tokens = moves.split(' ');
  final starts = rhythmBeats(tokens);
  return [
    for (final (b, start) in starts.indexed)
      tokens
          .sublist(start, b + 1 < starts.length ? starts[b + 1] : tokens.length)
          .join(' '),
  ].join('|');
}

void main() {
  group('rhythm beats', () {
    test('a trigger is one beat, other moves go by up to four', () {
      expect(_beats(kRightTrigger), "R U R' U'");
      expect(_beats(kYellowCross), "F|R U R' U'|F'");
      expect(_beats(kTPerm), "R U R' U'|R' F R2 U'|R' U' R U|R' F'");
      expect(_beats(kSune), "R U R' U|R U2 R'");
      expect(_beats(kMiddleRight), "U R U' R'|U' F' U F");
    });

    test('a lone move joins the beat before it', () {
      expect(_beats(kEdgePair), "Uw' R U R'|F R' F' R Uw");
      expect(_beats(kYPerm), "F R U' R'|U' R U R' F'|R U R' U'|R' F R F'");
    });

    test('a whole-cube turn stands alone', () {
      expect(_beats("Rw U2 x Rw U2"), 'Rw U2|x|Rw U2');
    });

    test('every move is in exactly one beat', () {
      for (final lesson in kLessons) {
        for (final algorithm in lessonAlgorithms(lesson)) {
          final tokens = algorithm.moves.split(' ');
          final starts = rhythmBeats(tokens);
          expect(starts.first, 0, reason: algorithm.moves);
          for (var i = 1; i < starts.length; i++) {
            expect(starts[i], greaterThan(starts[i - 1]));
          }
          expect(starts.last, lessThan(tokens.length));
        }
      }
    });
  });

  test('every algorithm card of every lesson says what it does, in every '
      'language', () {
    var cards = 0;
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);
      for (final lesson in kLessons) {
        final purposes = <String>{};
        for (final algorithm in lessonAlgorithms(lesson)) {
          final purpose = algorithmPurpose(
            l10n,
            lesson.id,
            lesson.size,
            algorithm.kind,
          );
          expect(
            purpose.trim(),
            isNotEmpty,
            reason: '$locale ${lesson.id} ${algorithm.kind.name}',
          );
          // Plain words only: no notation inside the sentence.
          expect(
            purpose,
            isNot(matches(RegExp(r"\b[RLUDFB]'"))),
            reason: '$locale ${lesson.id} ${algorithm.kind.name}',
          );
          expect(
            purposes.add(purpose),
            isTrue,
            reason: 'two cards of ${lesson.id} share a purpose in $locale',
          );
          cards++;
        }
      }
    }
    expect(cards, greaterThan(0));
  });

  testWidgets('the chant reads in the reading direction and marks double '
      'turns', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    final he = lookupAppLocalizations(const Locale('he'));
    final moves = MoveNotation.parseSequence(kSune, 3);
    late String ltr;
    late String rtl;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Builder(
          builder: (context) {
            ltr = sequenceWords(context, l10n, moves, 3);
            return const SizedBox();
          },
        ),
      ),
    );
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.rtl,
        child: Builder(
          builder: (context) {
            rtl = sequenceWords(context, he, moves, 3);
            return const SizedBox();
          },
        ),
      ),
    );
    expect(ltr, 'Up → Left → Down → Left  ·  Up → Left ×2 → Down');
    expect(rtl, contains('←'));
    expect(rtl, isNot(contains('→')));
    expect(rtl, contains('${he.dirLeft} ×2'));
  });
}
