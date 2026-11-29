import 'dart:isolate';

import '../cube/cube_state.dart';
import '../diagnostics/error_reporter.dart';
import '../cube/facelets.dart';
import '../solver/cube_solver.dart';
import '../solver/solve_step.dart';
import 'cubementor_bindings.dart';

/// [CubeSolver] backed by the C++ core through Dart FFI. Native calls run on
/// a short-lived background isolate so table building and searches never
/// block the UI; the tables themselves live in the native library and are
/// shared by every isolate of the process.
class NativeCubeSolver implements CubeSolver {
  @override
  bool supports(int size, SolveMethod method) =>
      solveMethodOffered(size, method);

  @override
  Future<void> prepare(int size) async {
    if (!supports(size, SolveMethod.layerByLayer)) return;
    try {
      await Isolate.run(() => CubeMentorBindings.instance.prepare(size));
    } on ArgumentError {
      // Missing library: reported by solve().
    } catch (error, stack) {
      // Warm-up only: a failure here must never reach the UI.
      reportError(error, stack, context: 'native prepare($size)');
    }
  }

  @override
  Future<SolvePlan> solve(CubeState cube, SolveMethod method) async {
    if (!supports(cube.size, method)) {
      throw const SolveException('unsupported');
    }
    final size = cube.size;
    final facelets = cube.toFacelets();
    final String json;
    try {
      json = await Isolate.run(
        () =>
            CubeMentorBindings.instance.solveJson(size, method.code, facelets),
      );
    } on ArgumentError {
      throw const SolveException('unavailable');
    } catch (error, stack) {
      // Any other failure crossing the FFI / isolate boundary becomes a
      // regular solve error the screens already handle.
      reportError(error, stack, context: 'native solve($size)');
      throw const SolveException('unavailable');
    }
    try {
      return SolvePlan.fromJson(json);
    } on SolveException {
      rethrow;
    } catch (error, stack) {
      // Malformed native output (FormatException, TypeError).
      reportError(error, stack, context: 'native solve result($size)');
      throw const SolveException('unavailable');
    }
  }
}
