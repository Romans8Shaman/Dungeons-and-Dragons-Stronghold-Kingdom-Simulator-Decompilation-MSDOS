# BUGFIXES.md — original-bug-fixes branch

Fixes for bugs in the ORIGINAL game (Stronghold: Kingdom Simulator, SSI /
Stormfront Studios, MS-DOS, 1993; this project's binary is version 1.00,
sha256 aebde62f…ec8cd), plus a separate section for bugs found in the PORT
(the decompiled C). Every fix here is for a bug first CONFIRMED in the
original binary — by code inspection of the original disassembly / the
verified-equivalent decompiled C, or by reproduction — never on a forum
claim alone. Confirmation method is recorded per bug.

Verification on this branch differs from the 1:1 runs by design: fixed
behaviour INTENTIONALLY differs from the original at the fixed spot. Per
fix: (a) a targeted test demonstrates the buggy behaviour on the original
and the corrected behaviour on the branch build (the difftest gates flag
exactly the intended difference and nothing else); (b) the DOSBox game
test (demo_cmp + part-13 rule) still passes; (c) no other function's
behaviour changes.

---

## RESEARCHED CANDIDATES (Phase 1, 2026-12-11)

### C1. Unit limit: dead units never free their slots; creating a unit in a
###     full world kills the game with a fatal "Error 29" / "Error 33"
- Sources: GameFAQs FAQ by _CooperTeam_ v2.1 (1998) Q45/Q46 — a global
  character cap including enemies exists, and Q46 states verbatim "It
  shows I made new characters, but I don't see them… It's a bug in the
  game. You may need to get a patch if that happens." SSI's own manual
  addendum (reproduced in camelotcrusade's Resources FAQ v1.2, 2009,
  §3.1): "There is a limit to the total number of units (friendly and
  enemy) in the world. If you can't generate new units, kill some
  monsters to free up unit slots." Steam community threads "Disappearing
  Units" (2025) and "public bath" describe the unit cap and units
  vanishing; the Steam "Error 26/27" thread reports players treating such
  errors as "a death sentence for a save tied to too many units on the
  map"; a GOG review (2025-05-30) reports "my units just disappear for no
  reason" on busy custom maps.
- Verdict: GENUINE ORIGINAL BUG — confirmed by code inspection (see
  ORIGINAL BUG 1 below). The shipped code never reclaims a dead unit's
  slot, so the addendum's own remedy (kill monsters to free slots) does
  not work, and when the table is exhausted the game does not refuse the
  new unit — it calls its fatal internal-error handler and exits.

### C2. "Error 26" crashes during play
- Sources: GOG and Steam reviews/threads ("Error 26 and error 27 freezes
  the game"; chance rises with large strongholds, many enemies, many
  battle sprites, long sessions).
- Code facts: Error 26 is raised by the picture-drawing functions
  (flat seg 223c: FUN_323c_06bc / 08ed / 0f7d) when a picture descriptor's
  type byte does not match the format the drawing routine expects — an
  internal-consistency trap, i.e. a symptom, not a root cause.
- Verdict: NOT FIXED — no distinct root cause confirmed. No legitimate
  game data path feeding a bad descriptor could be isolated, and no
  reproduction is available. The reports correlate with the same
  long-session / many-units conditions as C1; C1 is the confirmed,
  fixable defect in that family. The trap itself is the game's own
  error reporting and is left in place.

### C3. "Error 27" freeze
- Sources: same reviews/threads as C2.
- Code facts: the picture-drawing wrapper at flat 223c:0bf2 contains a
  leftover debug trap: for a descriptor type it does not recognise it
  prints the literal text "error(27)" and waits for a keypress
  (int 16h AH=0), which looks like a freeze, then returns.
- Verdict: NOT FIXED — same status as C2 (symptom-level trap, root
  cause not confirmed). Left in place rather than speculatively
  altered.

### C4. Custom worlds: "DO NOT exceed 30 monsters total"
- Source: SSI manual addendum errata (Resources FAQ §3.1).
- Code facts: the custom-world dialog (x_354f_1ae8) enforces a total of
  60 enemies across the four categories ("Too many enemies. 60 enemies
  maximum.") and that check works. No 30-entry monster table exists;
  the only hard limits found in code are that 60-enemy dialog check and
  the 80-record unit table of C1 (a 60-enemy custom world plus starting
  units already brings the table close to its limit, which is the
  plausible basis for the conservative "30" advice).
- Verdict: NOT A SEPARATE BUG — no defect confirmed beyond C1.

### C5. Dexterity not affecting thief/halfling physical damage
- Source: GameFAQs Mechanics Guide by Kashem v1.1 (2020) — phrased only
  as "is supposed to affect…", i.e. the author's own uncertainty.
- Verdict: NOT CONFIRMED — no defect isolated in the combat code; the
  claim is too weak to justify a change. Not fixed.

### C6. Elf Tree housing/food-storage not shown in the building info display
- Source: Resources FAQ §1.2 note.
- Code facts: per that source the values DO apply to the leader totals
  (verifiable in-game by building and chopping the tree); only the
  per-building info popup omits them.
- Verdict: NOT FIXED — display-only omission, underlying mechanic
  correct; no isolated code defect identified. Changing the info
  display without a confirmed defect would be speculative.

### C7. A "version 1.01" patch reportedly exists; GOG ships 1.00
- Sources: one GOG review (2024-12-10) claims 1.00 "is too bugged to
  play" and needs 1.01; the 1998 FAQ's "You may need to get a patch"
  (C1) is contemporaneous evidence a patch existed. MobyGames' patch
  page for the game lists no patch information; no 1.01 fix list or
  patch file could be located (searched 2026-12-11).
- Verdict: INFORMATIONAL — if a 1.01 fix list ever surfaces, its items
  should be added as candidates here. Our binary is 1.00 ("Stronghold
  V 1.00" string in the EXE).

---

## ORIGINAL-GAME BUGS — CONFIRMED AND FIXED

### ORIGINAL BUG 1 — Unit table never recycles dead units; creation in a
### full table is a fatal error instead of a refusal
Confirmed by code inspection of the original disassembly
(src/asm/seg_3ce8.asm, src/asm/seg_50b7.asm — the byte-identical asm
reconstruction) and the Ghidra decompilation:

- Units are 0xae-byte records referenced by a far-pointer table in
  segment 0x117a. The segment is exactly 0x140 = 320 bytes = 80
  pointers (segment table entry 14: seg 117a, maxoff 0x140). The unit
  count is the byte g_90e6 (DGROUP 0x90e6); the cap is 0x50 = 80.
- The count is written ONLY by game reset (= 0, three sites in
  seg_2463) and by the two creation functions (increment). It is never
  decremented, and the table is never compacted.
- A unit record's flags byte (+0x28) is only ever OR-ed with bits
  (0x01/0x02/0x04/0x08/0x10/0x16/0x20/0x40 at its various set sites); it
  is never cleared. Both creation functions first scan the table for a
  reusable slot whose record has +0x28 == 0 — a state no created record
  can ever return to — so the recycling scan can never fire. A dead
  unit (active byte +0x3d cleared by the combat code at seg_488d, the
  ONLY place +0x3d is cleared; +0x3d is set at creation/placement)
  keeps its slot forever.
- When no slot is reusable and the count has reached 80, the creation
  functions call the game's fatal error handler x_220a_0000 (which
  prints "Error %d", waits for a key, cleans up and exits to DOS):
  - x_3ce8_1835 (place/create-unit path): `cmp byte [0x90e6],0x50 /
    jb skip / push 0x1d / call error` — error(29).
  - x_50b7_0339 (spawn-unit-from-template path, used by the monster
    spawner x_50b7_004e via x_50b7_05a5): same shape — error(33).
- Net effect in play: a session can create at most 80 units EVER
  (recruits, leaders and monster spawns combined). The 81st creation —
  even if most earlier units are long dead — terminates the game. A
  savegame at the limit is a dead save: any further creation ends the
  session. This matches the player reports in C1, and contradicts SSI's
  addendum, which documents the cap as a soft limit on units in the
  world and advises killing monsters to free slots — impossible in the
  shipped code, because slots are never freed.

Fix (minimal, root-caused, in the decompiled C):
- x_3ce8_1835 and x_50b7_0339: the reusable-slot scan now tests the
  record's active byte (+0x3d == 0, i.e. a dead unit) instead of the
  never-cleared flags byte (+0x28 == 0). This makes the programmers'
  own recycling path work as written: the scan finds a dead unit's
  slot and the existing reuse code (free/replace in x_3ce8_1835,
  memset-and-reinitialise in x_50b7_0339) recycles it. Killing units
  now frees slots, as the addendum describes.
- x_3ce8_1835: when the table is genuinely full (80 units alive), the
  fatal error(29) call is replaced by the function's own existing
  graceful-refusal exit (the same cleanup calls its other refusal
  paths use); the just-allocated record is freed and no unit is
  created.
- x_50b7_0339: when the table is genuinely full, it returns 0xff
  (failure) instead of calling error(33); its sole caller
  x_50b7_05a5 checks for 0xff and skips the post-spawn bookkeeping
  for that unit (the spawn simply does not happen).
No other behaviour changes: below the cap, and whenever a dead slot is
recycled, the fixed functions are instruction-equivalent in effect to
the originals apart from the scan condition itself.

Verification (2026-12-11):
- Method: each touched function was FIRST transcribed faithfully
  (original scan condition and error calls intact) into src/manual/
  and proven equivalent to the original by difftest — x_50b7_0339:
  ok=242, DIFF=0, cov=95.6; x_3ce8_1835: ok=200, DIFF=0, cov=24.8;
  x_50b7_05a5: ok=92, DIFF=0, cov=70.6 (400 randomized trials each).
  The fix was then applied to the proven transcriptions, so every
  post-fix divergence is attributable to the fix itself.
- x_50b7_0339, planted-state difftest (unit count forced to 80–81,
  all table slots aliased to one record):
  - All slots alive: the faithful build matches the original exactly
    (DIFF=0, control). The fixed build diverges in 45/100 trials;
    the first recorded divergence is exactly the intended one — the
    original calls error(0x21) and the fixed build returns 0xff with
    no error call and no writes.
  - One dead record (+0x3d == 0): faithful control DIFF=0; the fixed
    build diverges in 100/100 trials, in every case by recycling
    slot 0 (memset/strcpy re-initialise the dead record and the
    function returns 0) where the original appends a fresh record
    and then calls error(0x21).
  - Unplanted default difftest of the fixed build: DIFF=0 (the
    harness's zeroed unit table stops both scans at slot 0, so the
    changed paths are only reachable under the plants above).
- x_3ce8_1835, targeted emulator probe (creation dialog stubbed to
  return a record; count forced to 80; same aliased table):
  - All slots alive: the original calls error(0x1d) and never
    returns. The fixed build makes NO error call: it frees the
    just-created record, runs the function's own cleanup calls
    (f_13ac_003e, f_13d5_0089) and returns normally, count still 80.
  - One dead record: the original calls error(0x1d) (no reclaim).
    The fixed build frees the dead record and selects its slot
    (g_90e4 becomes 1 = slot 0) and proceeds with the creation.
  - Difftest of the fixed build (default and under the cap plants):
    DIFF=0. Note the randomized harness cannot drive fn1's creation
    branch to completion (it sits behind the interactive
    character-creation dialog f_3ce8_1296), which is why the probe
    above carries the fn1 cap evidence; the scan/cap change itself
    is line-identical in shape to the fully plant-proven
    x_50b7_0339 change.
- x_50b7_05a5: difftest of the fixed build shows DIFF=63 of 92
  completed trials — expected and confined: in mocked trials the
  mocked x_50b7_0339 returns 0xff for roughly one call in eight
  (the mock's AX=0xffff choice), and every such trial diverges
  exactly at the post-spawn bookkeeping. The first recorded DIFF
  shows both sides calling x_50b7_0339 identically, after which
  the original performs the bookkeeping with index 255
  (f_1322_0020(…,255), f_136f_0052(…,255)) while the fixed build
  skips it and continues the spawn loop. A deterministic probe
  (x_50b7_0339 stubbed to return 0xff, position checks forced to
  pass) confirms the same contrast directly: the faithful build
  issues f_1322_0020(64,64,64,64,0,0,255) and
  f_136f_0052(63,64,115,255) / f_136f_0052(64,64,0,255); the fixed
  build issues no bookkeeping calls and returns 0xff cleanly.
- Game test (DOSBox, full hybrid build: the 507-function pass
  manifest plus x_3ce8_1835, x_50b7_0339, x_50b7_05a5 from
  build/manual/, plus the standard resident patches;
  build/manifest_bf1.txt): BOOTS-DEMO, and demo_cmp gives 15/16
  reference screens in order with the sole missing screen
  f03194d6dd and the proven variant f2f583afd3 present — a PASS
  under the part-13 rule. A same-conditions control recording of
  the unmodified pass build matched the branch build's behaviour
  exactly at 35 s (7/16, identical missing set).
- No other function is touched: the branch build's manifest is the
  pass manifest plus exactly the three functions above.

---

## PORT BUGS

(None identified yet in this work stream.)
