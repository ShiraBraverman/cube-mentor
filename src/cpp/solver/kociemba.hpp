// Kociemba two-phase solver for the 3x3x3.
//
// Phase 1 brings the cube into the subgroup G1 = <U, D, R2, L2, F2, B2>
// (all corners and edges oriented, middle-slice edges in the middle slice).
// Phase 2 solves within G1. Both phases run IDA* over coordinate move tables
// with pruning tables (distance lower bounds):
//   phase 1: slice x twist, slice x flip, twist x flip
//   phase 2: slice permutation x corner permutation,
//            slice permutation x U/D edge permutation
// solve() searches six orientations at once (each axis vertical, for the cube
// and for its inverse) and, after the first solution, keeps looking for
// shorter ones until the time budget runs out or the target length is reached.
#pragma once

#include <string>
#include <vector>

#include "../core/cubie.hpp"
#include "solve_step.hpp"

namespace cm {

struct KociembaOptions {
  /// Stop as soon as a solution of at most this many moves is found
  /// (0 = keep improving until the budget runs out or no shorter one exists).
  int targetLength = 0;
  /// Extra time spent improving after the first solution (milliseconds).
  double improveBudgetMs = 1.5;
  /// Longest phase-2 search tried for each phase-1 solution.
  int maxPhase2 = 12;
  /// Hard cap on the whole search, counted from its start (milliseconds,
  /// 0 = none). Only enforced once a solution exists, so a solve never fails
  /// on time; the first solution takes a few milliseconds.
  double maxMillis = 0;
  /// Once a solution reaches targetLength, keep improving it until this long
  /// after the start of the search (milliseconds, 0 = stop at once), so easy
  /// scrambles get their short solutions.
  double polishUntilMs = 0;

  /// The user-facing "Fast" 3x3 solve: once a solution of at most 20 moves
  /// (God's number) exists, keep improving it until 250 ms after the start;
  /// a deep scramble still short of 20 moves keeps searching up to 1.5 s and
  /// returns the shortest found. Shallow scrambles finish much sooner: the
  /// search ends by itself once every phase-1 depth below the best length was
  /// tried, which proves a solution of up to 13 moves optimal.
  static KociembaOptions twentyMoves() {
    KociembaOptions options;
    options.targetLength = 20;
    options.improveBudgetMs = 1500;
    options.maxMillis = 1500;
    options.polishUntilMs = 250;
    return options;
  }
};

/// Shortens a face-turn sequence: merges turns of the same face, also across
/// turns of the opposite face (`U D U'` becomes `D`), and drops turns that
/// cancel out.
std::vector<int> simplifyFaceTurns(const std::vector<int>& moves);

class KociembaSolver {
 public:
  /// Builds move and pruning tables on first use (thread-safe, ~11 MB).
  static void prepare();

  /// Solves 54 facelets (URFDLB order, faces identified by centers).
  static SolveResult solve(const std::string& facelets, const KociembaOptions& options = {});

  /// Face-turn indices of a solution and the length of its phase-1 part.
  static bool solveCubie(const CubieCube& cube, const KociembaOptions& options,
                         std::vector<int>& moves, int& phase1Length);
};

}  // namespace cm
