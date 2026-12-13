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

### C2/C3 — Instrumented reproduction hunt (2026-12-12): INVESTIGATED

- Method: the wrapper x_223c_0bf2 was ported faithfully (both
  difftest gates DIFF=0), then instrumented copies of the wrapper and
  of the error routine x_220a_0000 logged every trap to DOS files
  (HUNT27.TXT / HUNT26.TXT) before the game's own error handling ran:
  descriptor pointer and type byte, first 16 bytes, caller addresses,
  LRU cache head and pool counters per hit, plus an error-0 heartbeat
  on normal exit. A static pointer-lifetime audit covered every store
  of a resolved/constructed/pool descriptor pointer (verdicts in the
  hunt notes: all transient or generation-safe except one conditional
  battle-cache suspect, S1, whose trigger could not be staged
  keyboard-only). ~6.6 instrumented DOSBox session-hours of blind
  keyboard stress (menus, repeated full save loads, attract demo,
  loaded-world gameplay) on bugfix-based and master-based builds;
  game test of the instrumented build indistinguishable from the
  unmodified control. Full records: hunt/error2627/ in the hunt clone
  (AUDIT.md, POINTER_AUDIT.md, INSTRUMENTATION.md, CAMPAIGN.md,
  TRAP1_ANALYSIS.md).
- Result: ONE genuine error-26 reproduction. Leaf x_223c_06bc raised
  error 26 (return offset 0x070C, verified against the original EXE)
  on descriptor pointer 0044:0021 — a wild pointer into the BIOS data
  area, type byte 0x06 — during main-menu traffic immediately after a
  Load Game. The wrapper's error(27) path never fired in any session.
  A second campaign block on a logger version that also records the
  leaf's caller produced no further hit, so which producer delivered
  the wild pointer (a direct leaf caller, the wrapper, or the
  resolver) is NOT established.
- Verdict: INVESTIGATED, not fixed. The trap is confirmed real and
  reachable in ordinary play-adjacent traffic, but with the root
  cause unpinned a change to the trap or its callers would be
  speculative. The instrumented build is kept as a hunt tool; a
  future reproduction will name the exact call site.
- Block 3 (2026-12-12, second reproduction campaign, v2 logger):
  a further ~3.35 instrumented session-hours (48 completed rounds;
  bugfix ~1.68 h, master ~1.68 h) emphasising the first hit's
  conditions — Load Game followed by heavy main-menu traffic and
  loaded-world play, across the three save slots in STRONG.SAV.
  NO trap of any kind fired: 22 harvested HUNT26.TXT files contain
  22 ERR lines, all of them the error-0 normal-exit heartbeat (v2
  retl/x/y fields populated, logging channel confirmed live on both
  builds); zero HUNT27.TXT files. (One wave lost its in-progress
  round 9 in all four sessions to a runtime restart; incomplete
  rounds discarded, not counted.) Cumulative instrumented coverage
  is now ~9.9 session-hours with the single block-1 error-26
  reproduction standing alone — added negative evidence that the
  trap is rare in this traffic class (order of one hit per ~10
  session-hours of blind menu/load stress), and still no basis for
  attributing it to either build, since the master build's combined
  ~3.6 trap-free hours remain a small sample against that rate.
  Verdict unchanged: INVESTIGATED, not fixed. Records:
  hunt/error2627/CAMPAIGN.md block 3 and hunt/error2627/block3/.
- Blocks 4-7 extension (2026-12-13): the campaign reached
  ~24.5 instrumented DOSBox session-hours. Block 4 produced the
  hunt's first error-27 reproduction, in the post-Load-Game
  main-menu context, on a bugfix-based build carrying the hunt's
  ported wrapper. Unlike the block-1 error 26, its caller is
  fully identified: x_2786_0995, drawing a grid-A portrait from a
  valid type-0 node for a valid type-2 picture. The node's stored
  data pointer was independently read as 9243:0004 both through
  the wrapper's record and through the LRU walk, but the wrapper
  consumed 9243:003C — the stored pointer +0x38 — whose byte is
  picture data rather than a recognised descriptor type. The
  stored pointer, resource, index, and grid cell were all valid.
  Full record: hunt/error2627/W27_ANALYSIS.md.
- The +0x38 return path is now statically exhausted. The
  original resolver returns the record's +0x11 dword verbatim;
  no cache-path code performs data-pointer arithmetic; the
  ported wrapper's C-level consumption store is exact in a
  unicorn probe; and the one formerly unread component, runtime
  helper 0x12a6:0x0025, is the Borland far-pointer normalization
  helper — a pure function of its stack words that never
  dereferences the pointer and cannot write the +0x11 field
  (hunt/error2627/SEAM.md and HELPER25.md). What remains is not
  an identified instruction stream but the rebuilt build's
  thunk/overlay return-register environment, or a transient the
  static model does not capture.
- Dynamic discrimination (blocks 5-7): hybrid builds carrying
  the ported leaf x_223c_06bc but the ORIGINAL wrapper were run
  against the ported-wrapper builds under the same driving. In
  the error-27 hit's loadplay context the original-wrapper
  ("leaf") arm accumulated 60 completed rounds, ~4.0 clean
  session-hours, with no error 27 and no leaf-entry near-miss.
  That is ~10x the ported arm's ~0.4 in-context session-hours
  when its block-4 hit fired. Across the stress context as well,
  the leaf arm totals ~7.5 clean session-hours. The ported arm
  did not repeat the hit in ~3.8 further hours. On that
  pre-registered exposure criterion, the +0x38/error-27 anomaly
  is attributed to the ported-wrapper seam — a hunt-build
  artifact class, not an original-game mechanism. This is
  expressly a one-sample, balance-of-evidence attribution, not
  a demonstrated mechanism; a later original-wrapper or plain
  original hit would overturn it. Neither shipped build contains
  the hunt's ported wrapper or ported leaf.
- Block-1 error-26 class ledger, current state: (a) a corrupted
  stored descriptor pointer is CLOSED by a mechanical
  empty-intersection proof over the loader's DGROUP writes, all
  wrapper call-site stores, the resolver's +0x11 writers, and
  record-field stores (hunt/error2627/CLASSA.md); (b) the
  asynchronous-byte coincidence at 0040:0061 remains a possible
  mechanism in the abstract, but after the caller census,
  CLASSA closure, and the eliminations below it has NO surviving
  traced route by which the required wild pointer could have
  been delivered; (c) the ported-wrapper artifact class is the
  only class left with a live mechanism. The other candidate
  routes are eliminated: H-GRID is unreachable because the
  appearance-index producer domain is [0,248) (hunt/error2627/
  census/HGRID.md); S1 is closed because its battle-cache slots
  are write-only; and the load path is eliminated because the
  loader restores no descriptor pointer and post-load setup
  zeroes the relevant grids (hunt/error2627/census/LOADSTATE.md).
- Build-class exposure: both lifetime game-side trap hits —
  error 26 in block 1 and error 27 in block 4 — fired exclusively
  on builds containing hunt-ported code. The plain original has
  never produced either hit: ~1,300 early soak frames, all
  original control lanes, and 26 frame-watched rounds in blocks
  5 and 7 were clean. This strengthens the artifact attribution
  for error 27 and progressively incriminates the same class for
  the still-unnamed block-1 error-26 producer, but it does not
  formally identify that producer.
- Standing verdict after blocks 4-7: INVESTIGATED, not fixed.
  No original-game root cause for C2 or C3 is confirmed, and no
  fix has been made or is indicated on this evidence. The
  BUG 1 fix remains the only C-family code change; the traps
  themselves remain the original game's own reporting.
- Block 8 addendum (2026-12-13, seam-stress follow-up): the
  anomaly reproduced a second time — error 27 in round 1 of an
  overlay-churn stress lane on the near-miss variant of the
  ported wrapper (a different wrapper object and stack layout
  from block 4's), from the same caller function
  (x_2786_0995) on an equally valid node/picture pair. The
  consumed pointer this time bore no arithmetic relation to
  the stored data pointer (a wholesale substitution in
  transit), fitting the static proof that no traced
  instruction computes such an offset. Block 8 added 90
  completed rounds (~3.0 session-hours; cumulative ~27.5):
  40 ported-wrapper loadplay rounds and the remaining 19
  stress rounds clean, 10 more original-wrapper loadplay
  rounds clean (cumulative ~4.3 in-context hours), and 20
  plain-original loadplay rounds clean (frame census: menu
  and the benign Save-Name flow only; cumulative 46
  frame-watched original rounds, never a hit). The error-27
  attribution to the ported-wrapper seam is therefore no
  longer one-sample — it has fired twice, exclusively on
  ported-wrapper builds, across two wrapper layouts — though
  the instruction-level perturbing event inside the seam
  remains unisolated. Verdict unchanged: INVESTIGATED, not
  fixed; no original-game root cause is confirmed. Full
  record: hunt/error2627/W27B.md and CAMPAIGN.md block 8.
- Closing addendum (2026-12-13, transit micro-probe): the
  instruction-level perturbing event is now isolated. A unicorn
  micro-probe that boots the real startup of the block-8 build
  and replays the wrapper's resolver call under overlay churn
  (hunt records TRANSIT.md / TRANSIT_PROBE.md) caught the
  transit live: loading the resolver's overlay mid-transit makes
  the overlay manager relocate the executing wrapper's own
  overlay, and the manager's return-chain fixup walker — the
  store at seg_0403:0x0774 (`mov [bp+4], ax`), with the return-IP
  swap at seg_0403:0x0757 (`xchg ss:[bx+2], cx`) — rewrites the
  in-flight far-return segment words threaded through the stack
  (link at [node+0], return IP at [node+2], return CS at
  [node+4], SS-relative). The walker is original manager code,
  byte-identical in the original and every rebuild, and it
  behaved correctly in every replayed transit on both wrapper
  builds (exactly one legitimate return-CS fixup per transit).
  Its inputs, however, are the stack words callers leave in the
  chain's node/link positions, and the ported wrapper is the one
  element of the seam that changes those words: it calls the
  resolver after raising SP by 20 (a band of stale stack words
  inside the transit frame) and pushes the argument from a
  local mirror, where the original wrapper does neither. A
  walker misfire on that surface matches both firings' shapes
  (block 4: same-segment offset substitution; block 8:
  wholesale segment+offset substitution). On the whole
  evidence — two error-27 firings and the one error-26 firing,
  all on ported-wrapper hunt builds, across two wrapper
  layouts; zero hits on original-wrapper or plain-original
  builds in ~27.5 instrumented session-hours plus block 9's
  controls (16 further completed rounds, 8 per arm, clean) —
  both the error-26 class and the error-27 class are
  attributed to the hunt-build artifact class, with the
  mechanism named above. No original-game root cause for C2
  or C3 exists in the current evidence, no shipped build
  contains a ported wrapper, and no fix has been made or is
  indicated. This entry would be reopened by a single
  observation: an error 26, error 27, or near-miss log on an
  original-wrapper (leaf-hybrid) or plain-original build.
  Verdict: INVESTIGATED, closed on current evidence, not
  fixed (nothing to fix in the game).

### C2/C3 by-catch — Error 28 (0x1C) identified (2026-12-12): INVESTIGATED

- The by-catch: during block 1 of the instrumented campaign
  (stress_bf round 10, blind menu/Load-Game traffic, v2 logger),
  the all-errors logger recorded one error 28, return address
  28F4:1C1B, from a non-leaf caller. Static identification only;
  full record in hunt/error2627/ERROR28_ANALYSIS.md.
- What error 28 is: the fatal error the far-allocation wrappers in
  overlay 375a raise on a zero-byte allocation request. Exactly
  two sites in the whole program raise it (asm scan, C-port scan,
  and a byte-pattern scan of the original EXE agree):
  x_375a_075a (alloc) and x_375a_08d1 (farmalloc front-end), each
  `if (size == 0) error(0x1c)`. The sibling realloc x_375a_0822
  refuses a zero size with error 19 — a family of assertions, not
  an isolated check.
- Which site fired: overlay 375a as parsed from the hunt build
  carries three such sites — the two originals (return offsets
  0x07AE, 0x08F0) and the appended ported copy of x_375a_08d1 at
  return offset 0x1C1B, exactly the logged value (runtime segment
  28F4 = overlay 375a's loaded segment; the method is
  cross-validated by error 26's 0x070C). Disassembly of the
  appended copy matches the verified x_375a_08d1 port at every
  relevant instruction. In the original binary the same call
  returns at overlay offset 0x08F0.
- Reaching path: x_375a_08d1 has no cross-overlay callers; its
  only callers are the resource-cache functions x_375a_0cf8
  (resolver, stub 1337:0020) and x_375a_0e9b (loader, stub
  1337:007F), and both pass a type-0 resource record's stored
  size field (record+5, originating in the STRONG.DAT directory).
  Error 28 therefore fired because a zero-size resource record
  was resolved/loaded during the save-load world rebuild. Which
  of the two callers fired cannot be told from the log line;
  both pass the same field.
- Verdict: INVESTIGATED, not fixed — benign trap (assertion),
  reached once. The guard works as designed (nothing downstream
  legitimately consumes a zero-size allocation), and it is not a
  hunt-tool artifact: the instrumentation touched only the
  wrapper and the error routine, the firing function is the
  verified faithful port, and the zero arrived as game data
  through the cache callers — blind keyboard driving cannot
  fabricate records. Rejected: the 075a site (parked, not in the
  build; wrong offset), a direct caller computing zero (no such
  callers exist), and attributing the hit to the BUG 1 fix (one
  hit vs ~1.9 master hours; both hunt builds carry the identical
  site). Left explicitly open: whether a zero-size record can
  arise under legitimate play with shipped data/saves, versus
  only from the particular save/state the blind driving loaded —
  a data question (STRONG.DAT directory not reverse-engineered
  here, no legitimate-state staging attempted), not a code
  defect identified. A future reproduction should capture the
  record's id (record+1) at the trap.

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
- Verdict: SETTLED — NOT A BUG (combined bug hunt session 1,
  2026-12-11; read-only analysis of the manual and the code). The claim
  is refuted by both the game's own documentation and its code:
  - The shipped manual (SSI, 1993, Attributes section) defines the
    design: "Strength: Units with high Strength do greater damage to
    opponents in combat." — "Dexterity: Higher Dexterity units attack
    first." Damage is assigned to Strength alone, for every class;
    Dexterity is initiative. The Thief's primary attribute is Dexterity
    and the Halfling's are Strength and Dexterity, but the manual never
    assigns damage to Dexterity.
  - Ability layout proven from two independent code witnesses: unit
    record +0x29=STR, +0x2a=INT, +0x2b=WIS, +0x2c=DEX, +0x2d=CON,
    +0x2e=CHA, +0x2f=class (the info-display loop in seg_3ce8; and the
    creation-dialog class gates in FUN_4ce8_1296, which fit the
    standard order exactly: Elf gated on INT≥9, Dwarf on CON≥9,
    Halfling on CON≥9 and DEX≥9).
  - The ability-modifier function FUN_3b98_0c1e(unit, which) reads
    unit+0x29+which through the AD&D modifier table (≤3→−3, 4–5→−2,
    6–8→−1, 9–12→0, 13–15→+1, 16–17→+2, 18+→+3). Its damage-relevant
    call sites read which=0 (STR) — in FUN_69bd_22cb, added to a
    damage/effect value — and which=4 (CON): the battle-record builder
    x_3247_10a3 pushes the constant 4 (determined from the reconstructed
    asm, where the Ghidra decompilation had dropped the arguments), so
    battle record +0x31/+0x32 = template byte (template+0x3b) + CON
    modifier, clamped ≥1. which=3 (DEX) appears only in the defense
    function FUN_52b3_05d3, where the DEX modifier is subtracted
    alongside the armor digit for character types. No damage path
    anywhere reads DEX.
  - Corroborating detail: Kashem's AC figures (17→−1, 18→−2) do not
    match this game's modifier table (16–17→+2, 18+→+3). His numbers
    are the tabletop AD&D rules, not this game's — the guide imports
    tabletop expectations, which is the likely origin of the claim.
  Working as documented. No defect, no fix. CLOSED.

### C6. Elf Tree housing/food-storage not shown in the building info display
- Source: Resources FAQ §1.2 note.
- Code facts: per that source the values DO apply to the leader totals
  (verifiable in-game by building and chopping the tree); only the
  per-building info popup omits them.
- Verdict: NOT CONFIRMED — no isolated defect (combined bug hunt
  session 1, 2026-12-11; read-only analysis). The display function
  FUN_4ce8_056e is fully generic: an abilities block (record flags
  +0x28 bit 0x20), then a building block (bit 0x40, or a global
  override) printing Population, Food prod., Food stored, Housing,
  Food storage, Food sold/bought, Max. trade, Income, Vault storage,
  Fund Access, Common fund — the same fields, from the same record
  offsets, for every record. There is no building-type-specific branch
  anywhere in the display path, so there is no Elf-Tree case in code
  that could be wrongly skipped. Two earlier assumptions were
  corrected along the way: FUN_4ce8_217a is only a number formatter
  (digits with comma separators), and FUN_4ce8_044e computes the
  average of unit+0x84 over living units (the popularity "Current"
  figure) — neither computes housing or storage; the displayed values
  come straight from the record's fields. If an Elf Tree's
  housing/storage values do not appear, the cause would sit in the
  building-type data table or in which record the popup is handed —
  neither was isolated as a defect, and a fix is justified only on a
  clear isolated defect. Not fixed. CLOSED unless such a defect is
  isolated.

### C7. A "version 1.01" patch reportedly exists; GOG ships 1.00
- Sources: one GOG review (2024-12-10) claims 1.00 "is too bugged to
  play" and needs 1.01; the 1998 FAQ's "You may need to get a patch"
  (C1) is contemporaneous evidence a patch existed. MobyGames' patch
  page for the game lists no patch information; no 1.01 fix list or
  patch file could be located (searched 2026-12-11).
- Verdict: INFORMATIONAL — if a 1.01 fix list ever surfaces, its items
  should be added as candidates here. Our binary is 1.00 ("Stronghold
  V 1.00" string in the EXE).
- Addendum (combined bug hunt session 1, 2026-12-11): a second
  timeboxed search reached the same result — MobyGames' patch page
  for this game states "No patch information"; archive.org holds only
  v1.00 floppy images (English and German); the "Stronghold Update
  1.1" found on a warez-CD listing is for Firefly's 2001 Stronghold, a
  different game. No 1.01 patch or fix list exists in any source
  checked. CLOSED unless a fix list surfaces.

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

### PORT BUG 1 — x_4f37_1398 paged-menu "Previous"/"Next" pointers
### carried SS instead of DS; "Error 4" halt in the leader property
### screens (found by the general hunt's W6 wave, 2026-12-12)

Not an original-game bug: the original is clean. This entry is a
cross-reference only — the full evidence, root-cause analysis and
gate results are logged as FIX 1 in CHANGES.md, and the fix itself
was made on master and cherry-picked onto this branch unchanged
(the two x_4f37_1398 source copies are byte-identical on both
branches, so the bugfix build inherits the correction).

Summary: for paged lists (n >= 10) the original stores DS into the
arr[0]/arr[9] segment words for the DGROUP literals "Previous"
(0x5db9) and "Next" (0x5dc2); the port stored SS. On the port
builds those pointers read resident overlay code bytes as a string,
x_4f37_0456 drew them as menu line 9, and the text renderer trapped
with "Error 4" (leader sheet -> PROPERTY -> SUMMARY/NEXT after
opening the settlement panel at the start position on SAVE.001;
timing-dependent, traps at cycles 10000/50000, original clean at
3000-200000). Both shipped v1.0 packages run cycles=fixed 10000, a
trapping configuration; the releases are not rebuilt — that is the
owner's decision.
