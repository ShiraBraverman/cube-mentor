#include "kociemba.hpp"

#include <algorithm>
#include <array>
#include <atomic>
#include <chrono>
#include <cstdint>
#include <functional>
#include <mutex>
#include <system_error>
#include <thread>

#include "../core/coords.hpp"
#include "../core/notation.hpp"

namespace cm {
namespace {

using Clock = std::chrono::steady_clock;

constexpr int kMoves = 18;
constexpr int kTwist = 2187;   // 3^7 corner orientations
constexpr int kFlip = 2048;    // 2^11 edge orientations
constexpr int kSlice = 495;    // C(12, 4) positions of the slice edges
constexpr int kCPerm = 40320;  // 8! corner permutations
constexpr int kEPerm = 40320;  // 8! U/D edge permutations (in G1)
constexpr int kSPerm = 24;     // 4! slice edge permutations (in G1)

// G1 generators: U, U2, U', D, D2, D', R2, F2, L2, B2.
constexpr std::array<int, 10> kPhase2Moves = {0, 1, 2, 9, 10, 11, 4, 7, 13, 16};

// ---- Coordinates -----------------------------------------------------------

int twistCoord(const CubieCube& c) {
  int t = 0;
  for (int i = 0; i < 7; ++i) t = t * 3 + c.co[i];
  return t;
}

void setTwist(CubieCube& c, int t) {
  int sum = 0;
  for (int i = 6; i >= 0; --i) {
    c.co[i] = static_cast<uint8_t>(t % 3);
    sum += t % 3;
    t /= 3;
  }
  c.co[7] = static_cast<uint8_t>((3 - sum % 3) % 3);
}

int flipCoord(const CubieCube& c) {
  int f = 0;
  for (int i = 0; i < 11; ++i) f = f * 2 + c.eo[i];
  return f;
}

void setFlip(CubieCube& c, int f) {
  int sum = 0;
  for (int i = 10; i >= 0; --i) {
    c.eo[i] = static_cast<uint8_t>(f & 1);
    sum += f & 1;
    f >>= 1;
  }
  c.eo[11] = static_cast<uint8_t>(sum & 1);
}

struct SliceIndex {
  std::array<int16_t, 4096> ofMask{};
  std::array<uint16_t, kSlice> mask{};
  int goal = 0;

  SliceIndex() {
    ofMask.fill(-1);
    int next = 0;
    for (int m = 0; m < 4096; ++m) {
      int bits = 0;
      for (int b = 0; b < 12; ++b) bits += (m >> b) & 1;
      if (bits != 4) continue;
      ofMask[m] = static_cast<int16_t>(next);
      mask[next++] = static_cast<uint16_t>(m);
    }
    goal = ofMask[0xF00];
  }
};

const SliceIndex& sliceIndex() {
  static const SliceIndex index;
  return index;
}

int sliceCoord(const CubieCube& c) {
  int m = 0;
  for (int j = 0; j < 12; ++j) m |= (c.ep[j] >= FR ? 1 : 0) << j;
  return sliceIndex().ofMask[m];
}

void setSlice(CubieCube& c, int index) {
  const int m = sliceIndex().mask[index];
  int slice = FR;
  int other = UR;
  for (int j = 0; j < 12; ++j) c.ep[j] = static_cast<uint8_t>(((m >> j) & 1) ? slice++ : other++);
}

int cpermCoord(const CubieCube& c) { return permRank<8>(c.cp.data()); }
int epermCoord(const CubieCube& c) { return permRank<8>(c.ep.data()); }

int spermCoord(const CubieCube& c) {
  uint8_t p[4];
  for (int k = 0; k < 4; ++k) p[k] = static_cast<uint8_t>(c.ep[FR + k] - FR);
  return permRank<4>(p);
}

void setSperm(CubieCube& c, int index) {
  uint8_t p[4];
  permUnrank<4>(index, p);
  for (int k = 0; k < 4; ++k) c.ep[FR + k] = static_cast<uint8_t>(FR + p[k]);
}

// ---- Tables ----------------------------------------------------------------

struct Tables {
  std::vector<uint16_t> twistMove, flipMove, sliceMove;
  std::vector<uint16_t> cpermMove, epermMove, spermMove;
  std::vector<int8_t> sliceTwistPrune, sliceFlipPrune, twistFlipPrune;
  std::vector<int8_t> spermCpermPrune, spermEpermPrune;
};

template <typename Next>
void buildPrune(std::vector<int8_t>& table, int size, int start, const int* moves, int moveCount,
                Next next) {
  table.assign(size, -1);
  table[start] = 0;
  std::vector<int> frontier = {start};
  int8_t depth = 0;
  while (!frontier.empty()) {
    std::vector<int> following;
    ++depth;
    for (int s : frontier) {
      for (int k = 0; k < moveCount; ++k) {
        const int n = next(s, moves[k]);
        if (table[n] < 0) {
          table[n] = depth;
          following.push_back(n);
        }
      }
    }
    frontier.swap(following);
  }
}

const Tables& tables() {
  static Tables t;
  static std::once_flag once;
  std::call_once(once, [] {
    const auto& moves = moveCubes();
    t.twistMove.resize(kTwist * kMoves);
    t.flipMove.resize(kFlip * kMoves);
    t.sliceMove.resize(kSlice * kMoves);
    t.cpermMove.resize(kCPerm * kMoves);
    t.epermMove.assign(kEPerm * kMoves, 0);
    t.spermMove.assign(kSPerm * kMoves, 0);
    for (int i = 0; i < kTwist; ++i) {
      CubieCube c = CubieCube::identity();
      setTwist(c, i);
      for (int m = 0; m < kMoves; ++m)
        t.twistMove[i * kMoves + m] = static_cast<uint16_t>(twistCoord(multiply(c, moves[m])));
    }
    for (int i = 0; i < kFlip; ++i) {
      CubieCube c = CubieCube::identity();
      setFlip(c, i);
      for (int m = 0; m < kMoves; ++m)
        t.flipMove[i * kMoves + m] = static_cast<uint16_t>(flipCoord(multiply(c, moves[m])));
    }
    for (int i = 0; i < kSlice; ++i) {
      CubieCube c = CubieCube::identity();
      setSlice(c, i);
      for (int m = 0; m < kMoves; ++m)
        t.sliceMove[i * kMoves + m] = static_cast<uint16_t>(sliceCoord(multiply(c, moves[m])));
    }
    for (int i = 0; i < kCPerm; ++i) {
      CubieCube c = CubieCube::identity();
      permUnrank<8>(i, c.cp.data());
      for (int m = 0; m < kMoves; ++m)
        t.cpermMove[i * kMoves + m] = static_cast<uint16_t>(cpermCoord(multiply(c, moves[m])));
    }
    for (int i = 0; i < kEPerm; ++i) {
      CubieCube c = CubieCube::identity();
      permUnrank<8>(i, c.ep.data());
      for (int m : kPhase2Moves)
        t.epermMove[i * kMoves + m] = static_cast<uint16_t>(epermCoord(multiply(c, moves[m])));
    }
    for (int i = 0; i < kSPerm; ++i) {
      CubieCube c = CubieCube::identity();
      setSperm(c, i);
      for (int m : kPhase2Moves)
        t.spermMove[i * kMoves + m] = static_cast<uint16_t>(spermCoord(multiply(c, moves[m])));
    }

    std::array<int, kMoves> all;
    for (int m = 0; m < kMoves; ++m) all[m] = m;
    const int goal = sliceIndex().goal;
    buildPrune(t.sliceTwistPrune, kSlice * kTwist, goal * kTwist, all.data(), kMoves,
               [&](int s, int m) {
                 return t.sliceMove[(s / kTwist) * kMoves + m] * kTwist +
                        t.twistMove[(s % kTwist) * kMoves + m];
               });
    buildPrune(t.sliceFlipPrune, kSlice * kFlip, goal * kFlip, all.data(), kMoves,
               [&](int s, int m) {
                 return t.sliceMove[(s / kFlip) * kMoves + m] * kFlip +
                        t.flipMove[(s % kFlip) * kMoves + m];
               });
    buildPrune(t.twistFlipPrune, kTwist * kFlip, 0, all.data(), kMoves, [&](int s, int m) {
      return t.twistMove[(s / kFlip) * kMoves + m] * kFlip + t.flipMove[(s % kFlip) * kMoves + m];
    });
    buildPrune(t.spermCpermPrune, kSPerm * kCPerm, 0, kPhase2Moves.data(),
               static_cast<int>(kPhase2Moves.size()), [&](int s, int m) {
                 return t.spermMove[(s / kCPerm) * kMoves + m] * kCPerm +
                        t.cpermMove[(s % kCPerm) * kMoves + m];
               });
    buildPrune(t.spermEpermPrune, kSPerm * kEPerm, 0, kPhase2Moves.data(),
               static_cast<int>(kPhase2Moves.size()), [&](int s, int m) {
                 return t.spermMove[(s / kEPerm) * kMoves + m] * kEPerm +
                        t.epermMove[(s % kEPerm) * kMoves + m];
               });
  });
  return t;
}

// Canonical move order: never turn the same face twice in a row, and turn
// opposite faces in a fixed order (U before D, R before L, F before B).
inline bool redundant(int face, int lastFace) {
  return lastFace >= 0 && (face == lastFace || face + 3 == lastFace);
}

// ---- Search ----------------------------------------------------------------

// Best solution shared by the searches over several cube orientations, which
// may run on several threads.
struct SharedBest {
  KociembaOptions options;
  std::mutex mutex;  // guards moves, phase1Length and orientation
  std::vector<int> moves;
  int phase1Length = 0;
  int orientation = -1;
  std::atomic<int> length{31};
  std::atomic<bool> found{false};
  std::atomic<bool> stop{false};
  std::atomic<Clock::rep> deadline{Clock::time_point::max().time_since_epoch().count()};

  /// Called with the start of the search: arms the hard cap.
  void begin(Clock::time_point start) {
    started = start;
    if (options.maxMillis > 0) {
      deadline = (start + budget(options.maxMillis)).time_since_epoch().count();
    }
  }

  /// Moves the deadline to [millis] from now unless it is already sooner.
  void shortenDeadline(double millis) { shortenDeadline(Clock::now() + budget(millis)); }

  void shortenDeadline(Clock::time_point at) {
    const Clock::rep wanted = at.time_since_epoch().count();
    Clock::rep current = deadline.load();
    while (wanted < current && !deadline.compare_exchange_weak(current, wanted)) {
    }
  }

  bool pastDeadline() const { return Clock::now().time_since_epoch().count() > deadline.load(); }

  /// Records a solution if it beats the best one so far.
  void offer(const std::array<int, 32>& path1, int depth1, const std::array<int, 32>& path2,
             int depth2, int orientationIndex) {
    std::lock_guard<std::mutex> lock(mutex);
    const int total = depth1 + depth2;
    if (total >= length.load()) return;
    moves.assign(path1.begin(), path1.begin() + depth1);
    moves.insert(moves.end(), path2.begin(), path2.begin() + depth2);
    phase1Length = depth1;
    orientation = orientationIndex;
    length = total;
    if (!found.exchange(true)) shortenDeadline(options.improveBudgetMs);
    if (total <= options.targetLength) {
      // Good enough: keep polishing until polishUntilMs after the start, so
      // easy scrambles get their much shorter solutions (R U must not come
      // back as 8 moves), then stop.
      if (options.polishUntilMs > 0) {
        shortenDeadline(started + budget(options.polishUntilMs));
      } else {
        stop = true;
      }
    }
  }

  Clock::time_point started = Clock::now();

  static Clock::duration budget(double millis) {
    return std::chrono::duration_cast<Clock::duration>(
        std::chrono::duration<double, std::milli>(millis));
  }
};

class Search {
 public:
  Search(const Tables& t, const CubieCube& cube, int orientation, SharedBest& shared)
      : t_(t),
        cube_(cube),
        orientation_(orientation),
        shared_(shared),
        twist_(twistCoord(cube)),
        flip_(flipCoord(cube)),
        slice_(sliceCoord(cube)) {}

  /// Tries every phase-1 solution of exactly [depth1] moves.
  void searchDepth(int depth1) { phase1(twist_, flip_, slice_, 0, depth1, -1); }

 private:
  void tick() {
    if ((++nodes_ & 1023) == 0 && shared_.found && shared_.pastDeadline()) shared_.stop = true;
  }

  void phase1(int twist, int flip, int slice, int depth, int togo, int lastFace) {
    if (togo == 0) {
      if (twist == 0 && flip == 0 && slice == sliceIndex().goal) {
        // A phase-1 solution ending in a G1 move would have a shorter twin.
        const bool canonical =
            depth == 0 || (path1_[depth - 1] % 3 != 1 && turnFace(path1_[depth - 1]) % 3 != 0);
        if (canonical) phase2(depth);
      }
      return;
    }
    tick();
    for (int m = 0; m < kMoves && !shared_.stop; ++m) {
      const int face = turnFace(m);
      if (redundant(face, lastFace)) continue;
      const int nt = t_.twistMove[twist * kMoves + m];
      const int ns = t_.sliceMove[slice * kMoves + m];
      if (t_.sliceTwistPrune[ns * kTwist + nt] >= togo) continue;
      const int nf = t_.flipMove[flip * kMoves + m];
      if (t_.sliceFlipPrune[ns * kFlip + nf] >= togo) continue;
      if (t_.twistFlipPrune[nt * kFlip + nf] >= togo) continue;
      path1_[depth] = m;
      phase1(nt, nf, ns, depth + 1, togo - 1, face);
    }
  }

  void phase2(int depth1) {
    // Long phase-2 searches are expensive; a slightly longer phase 1 almost
    // always leaves a short phase 2.
    const int maxDepth2 = std::min(shared_.length - 1 - depth1, shared_.options.maxPhase2);
    if (maxDepth2 < 0) return;
    CubieCube c = cube_;
    for (int i = 0; i < depth1; ++i) c = multiply(c, moveCubes()[path1_[i]]);
    const int cp = cpermCoord(c);
    const int ep = epermCoord(c);
    const int sp = spermCoord(c);
    const int h = std::max(t_.spermCpermPrune[sp * kCPerm + cp], t_.spermEpermPrune[sp * kEPerm + ep]);
    if (h > maxDepth2) return;
    const int lastFace = depth1 > 0 ? turnFace(path1_[depth1 - 1]) : -1;
    for (int depth2 = h; depth2 <= maxDepth2 && !shared_.stop; ++depth2) {
      if (!search2(cp, ep, sp, 0, depth2, lastFace)) continue;
      shared_.offer(path1_, depth1, path2_, depth2, orientation_);
      return;
    }
  }

  bool search2(int cp, int ep, int sp, int depth, int togo, int lastFace) {
    if (togo == 0) return cp == 0 && ep == 0 && sp == 0;
    tick();
    if (shared_.stop) return false;
    for (int m : kPhase2Moves) {
      const int face = turnFace(m);
      if (redundant(face, lastFace)) continue;
      const int ncp = t_.cpermMove[cp * kMoves + m];
      const int nsp = t_.spermMove[sp * kMoves + m];
      if (t_.spermCpermPrune[nsp * kCPerm + ncp] >= togo) continue;
      const int nep = t_.epermMove[ep * kMoves + m];
      if (t_.spermEpermPrune[nsp * kEPerm + nep] >= togo) continue;
      path2_[depth] = m;
      if (search2(ncp, nep, nsp, depth + 1, togo - 1, face)) return true;
    }
    return false;
  }

  const Tables& t_;
  CubieCube cube_;
  int orientation_;
  SharedBest& shared_;
  int twist_;
  int flip_;
  int slice_;
  long nodes_ = 0;
  std::array<int, 32> path1_{};
  std::array<int, 32> path2_{};
};

/// Interleaves [searches] by phase-1 depth so that whichever orientation is
/// easiest finds the first solution.
void interleave(std::vector<Search*> searches, SharedBest& shared) {
  for (int depth1 = 0; depth1 <= 20 && depth1 < shared.length && !shared.stop; ++depth1) {
    for (Search* search : searches) {
      if (shared.stop || depth1 >= shared.length) break;
      search->searchDepth(depth1);
    }
  }
}

/// Searches every orientation, spread over up to one thread per core. The
/// tables are read-only, so the threads share them.
void runSearches(const std::vector<CubieCube>& cubes, SharedBest& shared) {
  const Tables& t = tables();
  std::vector<Search> searches;
  searches.reserve(cubes.size());
  for (size_t i = 0; i < cubes.size(); ++i) {
    searches.emplace_back(t, cubes[i], static_cast<int>(i), shared);
  }
  const size_t cores = std::max(1u, std::thread::hardware_concurrency());
  const size_t threads = std::min(searches.size(), cores);
  std::vector<std::vector<Search*>> groups(threads);
  for (size_t i = 0; i < searches.size(); ++i) groups[i % threads].push_back(&searches[i]);

  std::vector<std::thread> workers;
  for (size_t g = 1; g < groups.size(); ++g) {
    try {
      workers.emplace_back(interleave, groups[g], std::ref(shared));
    } catch (const std::system_error&) {
      // No thread available: this group runs on the calling thread instead.
      groups[0].insert(groups[0].end(), groups[g].begin(), groups[g].end());
    }
  }
  interleave(groups[0], shared);
  for (std::thread& worker : workers) worker.join();
}

// Whole-cube rotations that put each axis vertical in turn.
constexpr const char* kOrientations[] = {"", "z", "x"};

/// The cube that undoes [c]: c * inverse(c) is the identity.
CubieCube inverse(const CubieCube& c) {
  CubieCube inv;
  for (int i = 0; i < 8; ++i) {
    inv.cp[c.cp[i]] = static_cast<uint8_t>(i);
    inv.co[c.cp[i]] = static_cast<uint8_t>((3 - c.co[i]) % 3);
  }
  for (int i = 0; i < 12; ++i) {
    inv.ep[c.ep[i]] = static_cast<uint8_t>(i);
    inv.eo[c.ep[i]] = c.eo[i];
  }
  return inv;
}

/// True for the moves of G1 about [axis] (0 = U/D, 1 = R/L, 2 = F/B), e.g.
/// <U, D, R2, L2, F2, B2> for axis 0.
bool isPhase2Move(int m, int axis) { return turnFace(m) % 3 == axis || turnPower(m) == 2; }

}  // namespace

std::vector<int> simplifyFaceTurns(const std::vector<int>& moves) {
  // Each entry is (face, quarter turns 1..3).
  std::vector<std::pair<int, int>> out;
  for (int m : moves) {
    const int face = turnFace(m);
    int turns = turnPower(m);
    // Same face on top, or on the one below when the top is its opposite
    // face (opposite faces commute).
    int at = -1;
    const int n = static_cast<int>(out.size());
    if (n >= 1 && out[n - 1].first == face) {
      at = n - 1;
    } else if (n >= 2 && out[n - 1].first % 3 == face % 3 && out[n - 2].first == face) {
      at = n - 2;
    }
    if (at < 0) {
      out.emplace_back(face, turns);
      continue;
    }
    turns = (out[at].second + turns) % 4;
    if (turns == 0) {
      out.erase(out.begin() + at);
    } else {
      out[at].second = turns;
    }
  }
  std::vector<int> result;
  result.reserve(out.size());
  for (const auto& [face, turns] : out) result.push_back(face * 3 + turns - 1);
  return result;
}

void KociembaSolver::prepare() { tables(); }

bool KociembaSolver::solveCubie(const CubieCube& cube, const KociembaOptions& options,
                                std::vector<int>& moves, int& phase1Length) {
  SharedBest shared;
  shared.options = options;
  shared.begin(Clock::now());
  runSearches({cube}, shared);
  if (!shared.found) return false;
  moves = shared.moves;
  phase1Length = shared.phase1Length;
  return true;
}

SolveResult KociembaSolver::solve(const std::string& facelets, const KociembaOptions& options) {
  const auto start = Clock::now();
  SolveResult result;
  result.method = "kociemba";
  std::array<char, 6> colors;
  if (facelets.size() != 54) {
    result.error = cubeErrorName(CubeError::kBadLength);
    return result;
  }
  if (!centerColors3(facelets, colors)) {
    result.error = cubeErrorName(CubeError::kBadColors);
    return result;
  }
  CubieCube cube;
  const CubeError status = toCubie(facelets, 3, colors, cube);
  if (status != CubeError::kNone) {
    result.error = cubeErrorName(status);
    return result;
  }

  // The same cube seen with each axis vertical, then the inverse of each:
  // a solution of the inverse cube, reversed and inverted, solves the cube,
  // and is often shorter. faceMap[o][f] is the face of the real cube that
  // plays face f in orientation o.
  std::vector<CubieCube> cubes;
  std::vector<std::array<int, 6>> faceMap;
  std::vector<bool> inverted;
  for (const char* token : kOrientations) {
    FaceletCube rotated{3, facelets};
    std::array<int, 6> map = {0, 1, 2, 3, 4, 5};
    LayerMove rotation;
    if (parseMove(token, 3, rotation)) {
      rotated.apply(rotation);
      for (int f = 0; f < 6; ++f) {
        map[f] = faceOfNormal(rotateQuarter(faceNormal(f), rotation.axis, 4 - rotation.quarterTurns));
      }
    }
    std::array<char, 6> rotatedColors;
    CubieCube c;
    if (!centerColors3(rotated.f, rotatedColors) ||
        toCubie(rotated.f, 3, rotatedColors, c) != CubeError::kNone) {
      continue;
    }
    cubes.push_back(c);
    faceMap.push_back(map);
    inverted.push_back(false);
  }
  const size_t axes = cubes.size();
  for (size_t o = 0; o < axes; ++o) {
    cubes.push_back(inverse(cubes[o]));
    faceMap.push_back(faceMap[o]);
    inverted.push_back(true);
  }

  SharedBest shared;
  shared.options = options;
  shared.begin(start);
  runSearches(cubes, shared);
  if (!shared.found) {
    result.error = "notFound";
    return result;
  }
  const std::array<int, 6>& map = faceMap[shared.orientation];
  std::vector<int> moves;
  if (inverted[shared.orientation]) {
    for (auto it = shared.moves.rbegin(); it != shared.moves.rend(); ++it) {
      moves.push_back(turnFace(*it) * 3 + (2 - *it % 3));
    }
  } else {
    moves = shared.moves;
  }
  for (int& m : moves) m = map[turnFace(m)] * 3 + m % 3;
  moves = simplifyFaceTurns(moves);
  // Phase 2 is the longest tail of quarter turns about the searched vertical
  // axis and half turns: from there on the cube is oriented, with the
  // middle-layer edges in the middle layer. For a solution of the cube itself
  // this is exactly the searched phase 2; inverse solutions get the same
  // state-based split.
  const int axis = map[0] % 3;
  size_t phase2Start = moves.size();
  while (phase2Start > 0 && isPhase2Move(moves[phase2Start - 1], axis)) --phase2Start;
  for (size_t i = 0; i < moves.size(); ++i) {
    SolveStep step;
    step.move = faceTurnName(moves[i]);
    const bool first = i < phase2Start;
    step.phase = first ? "kociembaPhase1" : "kociembaPhase2";
    step.explanation = first ? "kociembaPhase1Explain" : "kociembaPhase2Explain";
    result.steps.push_back(step);
  }
  result.ok = true;
  result.millis = std::chrono::duration<double, std::milli>(Clock::now() - start).count();
  return result;
}

}  // namespace cm
