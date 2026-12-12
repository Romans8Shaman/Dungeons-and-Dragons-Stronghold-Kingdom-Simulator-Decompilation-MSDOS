# Error 28 (0x1C) by-catch — identification (2026-12-12)

Follow-up to the block-1 by-catch recorded in CAMPAIGN.md. Static
analysis only; no reproduction was staged (see "What remains open").

## The hit

```
ERR t=1030/1D62 err=001C ret=28F4:1C1B cbp=1308 desc=0000:0000 typ=00
b=00000000000000000000000000000000 odat=0000:0000 lru=019E:0008
lid=00000000 ldat=0000:0000 pool=0D7B base=41080004 voff=004F24AE
```
stress_bf round 10 (instrumented bugfix build, blind keyboard
menu/Load-Game traffic, v2 logger). One hit in ~6.6 campaign hours;
the master-based build produced none.

## What error 28 is

Error 28 is the fatal error raised by the game's far-allocation
wrappers in overlay 375a when they are asked to allocate **zero
bytes**. Exactly two sites in the whole program raise it (verified
three ways: asm scan for `push 0x1c` + error-thunk call, C-port scan
for `f_12ce_0020(0x1c)`, and a byte-pattern scan `6A 1C 9A` of the
original EXE, sha256 aebde62f…c8cd):

- `x_375a_075a` (alloc): special-cases size 0x0000FA0F (a cached
  block), otherwise calls error(0x1c) when size == 0.
- `x_375a_08d1` (farmalloc front-end): `f_12f8_0039(0); if (n == 0)
  error(0x1c);` then allocates via f_13a6_002a (when DGROUP 0x61b0 is
  set) or the RTL farmalloc f_0000_1842, retrying through
  x_375a_1196 (cache purge) on failure.

The guard is a family pattern, not an isolated check: the sibling
realloc `x_375a_0822` refuses a zero size with a different fatal
error (0x13 = 19). The allocator layer treats a zero-size request
as a programming error, never as a serviceable request.

## Which site fired — offset evidence

The campaign builds are port builds: replaced functions are appended
to their own overlay's code (build_exe.py) and the original entry
jmps to the appended copy, so a ported function's runtime offsets
sit above the original codesize. Overlay 46 (flat seg 375a, original
codesize 0x14BE) parsed out of build/q_hunt.EXE contains exactly
three `push 0x1c; lcall error-thunk` sites:

| push offset | return offset | identity |
|---|---|---|
| 0x07A7 | 0x07AE | original x_375a_075a site (not replaced) |
| 0x08E9 | 0x08F0 | original x_375a_08d1 site |
| 0x1C14 | **0x1C1B** | appended ported copy — the logged site |

Disassembly of the appended function at 0x1BFD matches the verified
C port of x_375a_08d1 instruction-for-instruction at the relevant
points: `push 0; call f_12f8_0039`; `mov ax,[bp+8]; or ax,[bp+6];
jnz skip`; `push 0x1c; call error` (call at 0x1C16, return address
0x1C1B — exactly the logged ret offset); then the g_61b0 branch to
f_13a6_002a / RTL farmalloc and the retry loop. Runtime segment
28F4 is therefore overlay 375a's loaded segment in that session.
The method is cross-validated by error 26: overlay 35 in the same
build carries its leaf site at return offset 0x070C, the logged
error-26 value. The master-based hunt build (q_huntm.EXE) carries
the identical 0x1C1B site — it simply never hit the state.

## The reaching path

x_375a_08d1 has no cross-overlay callers (no call through its stub
1337:0079 exists in the asm or the C ports). Its only callers are
the two resource-cache functions in the same overlay, and both pass
a resource record's u32 size field at record+5:

- `x_375a_0cf8` — the cache resolver (stub 1337:0020; the type-0
  descriptor resolution every leaf draw uses): when the record at
  the LRU head has no data pointer yet, it calls
  x_375a_08d1(rec->size) and raises error(0x47) if the allocation
  returns null.
- `x_375a_0e9b` — the cache loader (stub 1337:007F): for a type-0
  record it calls x_375a_08d1(rec->size) up front to obtain the
  load buffer, then reads the resource from file (id at record+1,
  handle table via g_4e4) and publishes it as the record's data.

Record size fields are never written inside overlay 375a; records
are built by the resource loader from the STRONG.DAT directory.
Error 28 therefore fires exactly when a type-0 resource record
whose size field is 0 is resolved or loaded. In the session that
happened during blind Load Game traffic — save loads rebuild the
world through the resource cache — so a zero-size record was among
those resolved. The log line's desc=0000:0000 and small cbp are
consistent with this non-leaf caller (the logger's descriptor slot
holds no descriptor for an allocator caller). Which of the two
cache callers fired cannot be told from the v2 ERR line (it carries
no caller-of-caller field for this path); both pass the same field,
so the distinction does not affect the verdict.

## Classification: benign trap (assertion), reached once; not a
## hunt-tool artifact; legitimate-play reachability of the
## zero-size record left open

- The trap itself is a deliberate assertion in the allocator: a
  zero-byte allocation is a state the programmers fenced off with
  a fatal error, in three sibling wrappers (errors 28/28/19).
  Nothing downstream consumes a zero-size allocation legitimately —
  the resolver's next step after a successful allocation is a file
  read of rec->size bytes followed by use of the buffer.
- Not a hunt-tool artifact: the instrumentation touched only the
  wrapper x_223c_0bf2 and the error routine x_220a_0000 — neither
  passes through overlay 375a or record construction. The firing
  function is the verified faithful port of x_375a_08d1
  (analysis/verified.tsv, r16y), and its zero test disassembles
  identically to the original's. The n == 0 argument arrived as
  data (a record's size field) through the cache callers; blind
  keyboard driving sends keys only and cannot fabricate records,
  and the instrumented build passed the game test
  indistinguishable from the unmodified control.
- What is NOT established: whether a zero-size type-0 record can
  arise under legitimate play with the shipped data and saves
  (a zero-length entry in the STRONG.DAT directory, or a record
  built for an absent resource id during a save load), versus only
  from the particular save/state the blind driving happened to
  load. STRONG.DAT's directory format was not reverse-engineered
  for this follow-up, and no legitimate-state staging was
  attempted. That question is left explicitly open.

## Rejected hypotheses

- **The 075a site fired.** Rejected: x_375a_075a was parked and is
  not in the hunt build; its original code sits at return offset
  0x07AE, not 0x1C1B, and the appended function at 0x1BFD
  disassembles as 08d1 (no 0xFA0F special case; the farmalloc
  branch and retry loop are present).
- **Logger/wrapper slot corruption (instrumentation artifact).**
  Rejected for the reasons above: disjoint code paths, faithful
  port, data-borne argument, clean game test and heartbeats.
- **The BUG 1 fix caused it (bugfix build only).** Unproven and
  not claimed: one hit against ~1.9 master-build hours is far too
  small a sample — the same caveat CAMPAIGN.md records for
  error 26. Both hunt builds carry the identical site.
- **A direct caller computed a zero size.** Rejected: no direct
  cross-overlay callers of 08d1 exist; both real callers pass a
  record's stored size field, so the zero was in game data/state,
  not computed at a call site.

## Verdict

INVESTIGATED, not fixed. Error 28 is the allocator's zero-size
assertion, raised by x_375a_08d1 (return offset 0x1C1B in the
hunt build, 0x08F0 in the original binary) when the resource
cache resolved/loaded a type-0 record with a zero size field
during Load Game traffic. Changing the guard, the allocator, or
the cache callers on this evidence would be speculative: the
guard is working as designed, and the open question — how a
zero-size record arose — is a data question, not a code defect
identified here. If a future session reproduces it, the record's
id (record+1) at the trap is the first thing to capture; the
current logger does not record it for this path.
