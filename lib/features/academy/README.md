# academy

Interactive, localized lessons (Milestone 4).

- `model/lesson.dart`: lessons and steps. Each step pairs a plain-language
  explanation and a "hold the cube with ___ on top" prompt with a 3D
  demonstration: the cube starts at `setup + inverse(demo)`, so playing the
  demo always shows exactly what the algorithm fixes.
- `model/lesson_catalog.dart`: the catalogue (beginner 3x3, intro to CFOP,
  2x2 beginner/Ortega, big-cube reduction and parity) and its text lookups.
  Texts live in the ARB files.
- `model/academy_progress.dart`: completed lessons and the last one opened
  (shared preferences); powers the Home "Continue learning" card.
- Stage 1 of every lesson is a Goal / How to hold it / How / Why it works
  card (`introGoalText`, `introHoldText`, `introHowText`, `introWhyText`).
  Texts follow `CubeMentor_Master_Curriculum_Localization_Reference.md`:
  "layer" (never "crown", except French *couronne*), one 2x2 finish route
  (Sune, then T-perm or Y-perm), a single 5x5 edge parity, and every
  algorithm named in a text matches the lesson's 3D demonstration.
- `model/move_chunks.dart`: splits every demonstration stretch into the
  groups a learner thinks in (top turn, right trigger, tuck-in, yellow-cross
  move, T-perm...). `cue_text.dart` names each group (`chunkTitle`) and says
  why it is played now (`chunkCaption`, with the real piece colors).
- `widgets/lesson_coach.dart`: the fixed-height phase panel (group name,
  Up / Left / Down / Right chips, the move in words) and micro-caption;
  `widgets/stage_cube.dart`: the per-lesson stage picture on the list.
- Examples cover every real-cube case of a step (e.g. yellow cross: line,
  L, dot), each a labeled `LessonStep` whose `parts` play as called-out
  stretches; `test/flutter/walkthrough_test.dart` checks every callout
  against the cube.
- `lesson_screen.dart`: plays a lesson on the shared 3D session with the
  guided-playback arrows; "Show me" animates the demo, swipes follow it.

Every lesson is open (no padlocks). Entries go through the silent shared
free-entry counter (`lib/core/ads/free_entries.dart`); every entry counts.

The stage bar joins Explanation, Examples, Practice and Next with
reading-order arrows (no numbers). Examples count "Example X of Y" over the
full case set; Practice is always three on-screen rounds
(`Lesson.rounds`, fully colored, well scrambled). A row of dots under the
case title jumps straight to any example or practice round, back or
forward, even mid-demonstration (Previous / Next step through the moves).
Every example of a lesson has its own short case title ("Case: L-shape",
"White facing up"), simplest case first; `academy_test.dart` checks that no
two examples of one lesson share a title in any language. The coach under the cube
(`widgets/crisp_coach.dart`, `widgets/lesson_coach.dart`) is always open:
the algorithm's catchy name, its moves as arrowed boxes with the current one
lit green, and a green "why" box that becomes a ✓ checklist when one piece
takes several sub-steps. The Explanation lists each named algorithm
(`model/lesson_algorithms.dart`) with a looping 3D preview, a one-sentence
purpose under its name (`algorithmPurpose` in `model/cue_text.dart`, one
`algoPurpose*` string per algorithm, lesson- and size-specific where the
same moves do a different job) and its moves as a rhythmic chant
(`RhythmFlow`): direction words over their notation, joined by
reading-order arrows (`→`, `←` in RTL) inside a beat and by a dot between
beats (`rhythmBeats` in `model/move_chunks.dart`: a hand trigger is one
beat, other moves go by up to four), with `×2` on double turns. The same
beats split the move boxes (`RhythmChips`) of the coach, the algorithm
practice sheet and the 3D Solver, and the chant also sits under each Pattern
Library preview. A corner twist shows a "bottom looks messy" reassurance and a
finished yellow top gets a sticker burst. The finish page has five
tap-to-tick real-cube challenge stars per lesson, with buttons to scan a
real cube or practice on a scrambled 3D cube. A `×2` pill
(`solver_3d/widgets/double_turn_badge.dart`) sits above the cube on every
half-turn step.
