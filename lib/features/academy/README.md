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
free-entry counter (`lib/core/ads/free_entries.dart`); the "Meet the cube"
warm-up and a lesson re-opened within 10 minutes never count.

The coach under the cube (`widgets/crisp_coach.dart`) shows one big arrow
and one short phrase per turn, with a "2 of 4" counter and a chant for
repeated triggers; notation and the longer "why" are behind its "?". A
corner twist shows a "bottom looks messy" reassurance, a finished yellow
top gets a sticker burst, and every finished example or walkthrough asks
"Does your real cube match?" (Yes! / Show me again) before moving on. The
finish page has five tap-to-tick real-cube challenge stars per lesson. A `×2` pill
(`solver_3d/widgets/double_turn_badge.dart`) sits above the cube on every
half-turn step.
