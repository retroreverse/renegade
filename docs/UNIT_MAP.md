# Renegade 05-11 unit map

> **Version note.** The project is labelled "Renegade 05-11-94". Its target binaries are byte-identical to `raw2/RENEGADE__rg0511.zip`: `RENEGADE.EXE` md5 `e11ab4240741e082e04fdcaf7e47e868` (86,784 B) and `RENEGADE.OVR` md5 `a46402a787dd4dd16ee5313263b8dea9` (583,587 B). That archive dates both files **1996-05-11**, and its `WHATSNEW.511` and docs call the release "v5-11Exp". This is the **Renegade 05-11-96** release, not a 1994 build. The project name was left unchanged.

There are 86 units:

- 1 program segment (`RENEGADE`)
- 4 linked Borland RTL units (`SYSTEM`, `CRT`, `DOS`, `OVERLAY`)
- 5 resident user units
- 76 FBOV overlays in `RENEGADE.OVR`

`PRINTER` stays in `rtl_units` but is not linked.

## Toolchain

| Item | Value | Evidence |
|---|---|---|
| Compiler | TP 7.00 retail, Oct 30 1992 (`<toolchains>/tp700`) | `tptc.py probe --unit CRT`: tp700 **MATCH** (1395 equal, 8 reloc, 162 data, 1 pad byte = all 1,568 B). tp700-oct05 **DIFF** (53 unexplained). |
| Command line | `/B /GS /GP /$G+ /$I-` (`exhume.toml` `opts`) | **G+:** `imul r,imm` and `leave` everywhere. IS286 overrides with `{$G-}`. **I-:** no `IOCheck` calls after file ops. **/GP:** unit vars are MAP publics (FILE13 needed them hoisted). |
| Unit headers | Donor headers as-is: `{$A+,B-,D-,E-,F+,I-,L-,N-,O+,R-,S+,V-}` for overlays; COMMON `{$…O-,S-…}` | **F+:** `retf` everywhere. **S+:** StackCheck call `105F:0530` in every overlay prologue. **O+:** string literals copied to a temp via System `1006` before passing. **B-:** short-circuit booleans in EVENT/MENUS3. **A+**, **R-**, **V-**: donor values; all 12 matched units compile identically with them (no range-check calls). **X:** TP default (on); no matched code exercises it. |
| Init chain | SYSTEM `105F:0000` → IS286 `1056:004B` → CRT `0FF4:000D` → program body | MZ entry far calls |

## Systematic 05-11 (1996) vs Y2K donor differences

The donor is `rgy2ksrc` (Renegade Y2K). Every byte-matched unit needed only these kinds of patches:

1. **Value string params.** The 1996 code has value string params where Y2K says `const` (`fn:astr`, `mstr:astr`, `s:astr`, `editing:astr`). The callee copies the param into a local with a max-length clamp (`cmp al,0A0h`).
2. **Two-digit years** in TIMEFUNC (`inc(dt.year,1900)`, `str(dt.year-1900,s2)`). `ToDate8` does not exist.
3. **Records.**
   - `ulfrec.date` is `string[8]` (record 146 B; Y2K `[10]` = 148 B). Patched in `src/RECORDS.PAS`.
   - `userrec.sflags` is 1 byte. Every userrec field after it sits 1 byte lower than in Y2K (`vote` at 0x16F, `sl` at 0x1CF). This is not patched yet: we don't know which 3 `suflags` were dropped.
   - `generalrec` path fields are `string[40]` (41-byte spacing). The record base is `DS:3462`; EVENT confirms it (`lowtime/hitime` at `general+0x1C6` = `DS:3628`).
4. **COMMON var block.** It follows Y2K declaration order, but `dktoday/uktoday:longint` are absent. Evidence: `usernum` is at `DS:79B6`, the next variable `chelplevel` at `DS:79B8`, and the 1-byte refs at 79B8–79BF fit the Y2K order. Patched in `src/COMMON.PAS`.
5. **Small source drift:**
   - string capitalisation (`'Error sorting files!'`, `'Error renaming temp files while packing.'`)
   - `ioresult <> 0` instead of `= 2`
   - swapped comparison operands (TP evaluates the right-hand call first when both operands of a longint comparison are calls)
   - units dropped from `uses` (`dffix`, `doors`, `file1`)
   - `checkeventday` private, `sysopavailable` in the interface

## Confidence

| Level | Count | Meaning |
|---|---:|---|
| MATCHED | 12 | Whole unit byte-identical; passes `gate.py check --fail-test`. |
| HIGH | 66 | RTL by probe/size/init chain, or a dominant same-name `rgy2k` string-donor hit (≥8 strings, or entry count = Y2K interface count). |
| MEDIUM | 8 | Named from call graph, unique strings or entry shape only, or two donors compete (SYSOP8 vs RG_MCFG). |

"Entries 1996 / Y2K" compares overlay stub entries with the routines declared in the same-named `rgy2k` interface. Stub entry order is interface declaration order. Donor hit counts come from [LINEAGE_MAP.md](LINEAGE_MAP.md).

## Units

| Unit | Orig id | Kind | Size | Ovl# | Entries 1996 / Y2K | Confidence | Evidence |
|---|---|---|---:|---:|---|---|---|
| `RENEGADE` | RENEGADE | program | 4,016 |  |  | HIGH | Program segment; strings match `renegade.pas` (16 hits) and TG2.5 `BBS.PAS`. |
| `COMMON` | RES00 | resident | 38,720 |  |  | HIGH | Resident; 38,720 B. 27 string hits in `common.pas`. Every overlay calls it. Typed consts and the var block follow Y2K declaration order (TempPause DS:0758 … smread DS:0795; memuboard DS:6E32 … Next DS:7390), except `dktoday/uktoday` are absent. |
| `SPAWNO` | RES01 | resident | 4,624 |  | 2 / 2 | MATCHED | "SPAWNO v4.10" string; init + `SPAWN` entry; SPAWNTP.OBJ data at DS:7DBC. **Patch:** donor `spawno.pas` + `SPAWNTP.OBJ` verbatim (SPAWNO v4.10). |
| `MENUS` | RES02 | resident | 9,360 |  |  | HIGH | Resident; 29 string hits in `menus.pas`; calls MENUS2/3/4. |
| `FILE3` | RES03 | resident | 992 |  | 1 / 1 | MATCHED | "Recheck all directories?" string; resident in 05-11 (overlayed in Y2K). **Patch:** donor `file3.pas` verbatim. |
| `OVERLAY` | OVERLAY | rtl | 1,872 |  |  | HIGH | Borland RTL. 1,872 B; matches the TP7 OVERLAY size Telegard 3.01 shows (0x750). No strings, INT 3Fh manager. |
| `DOS` | DOS | rtl | 1,328 |  |  | HIGH | Borland RTL. 1,328 B (TG 3.01 DOS 0x570 links a different subset). Called by TIMEFUNC for GetDate/GetTime. |
| `CRT` | CRT | rtl | 1,568 |  |  | HIGH | Borland RTL. `tptc.py probe --unit CRT`: tp700 (Oct 30 1992) MATCH (1395 equal, 8 reloc, 162 data, 1 pad); tp700-oct05 DIFF (53 unexplained). Third init (0FF4:000D). |
| `IS286` | RES07 | resident | 144 |  | init only | MATCHED | "Renegade requires an 80286" string; second init in the chain (1056:004B). **Patch:** donor `is286.pas` verbatim. |
| `SYSTEM` | SYSTEM | rtl | 7,824 |  |  | HIGH | Borland RTL; first init (105F:0000); Input/Output DS:BA74/BB74. |
| `WFCMENU` | OVL00 | overlay | 10,822 | 0 | 2 / 2 | HIGH | Strings: 21; top donor rgy2k:wfcmenu.pas (17 / 223.05). |
| `LOGON` | OVL01 | overlay | 13,524 | 1 | 1 / 1 | HIGH | Strings: 81; top donor rgy2k:logon.pas (69 / 936.04). |
| `NEWUSERS` | OVL02 | overlay | 3,002 | 2 | 2 / 2 | HIGH | Strings: 15; top donor rgy2k:newusers.pas (14 / 151.34). |
| `COMMON2` | OVL03 | overlay | 14,038 | 3 | 8 / 8 | HIGH | Strings: 49; top donor rgy2k:common2.pas (43 / 702.74). |
| `SYSCHAT` | OVL04 | overlay | 4,660 | 4 | 3 / 4 | HIGH | Strings: 27; top donor rgy2k:syschat.pas (24 / 288.71). Entry count differs from Y2K (3 vs 4). |
| `EMAIL` | OVL05 | overlay | 15,708 | 5 | 7 / 7 | HIGH | Strings: 98; top donor rgy2k:email.pas (68 / 906.21). |
| `MAIL0` | OVL06 | overlay | 10,124 | 6 | 12 / 12 | HIGH | Strings: 41; top donor rgy2k:mail0.pas (29 / 245.95). |
| `FILE8` | OVL07 | overlay | 5,789 | 7 | 2 / 3 | HIGH | Strings: 26; top donor rgy2k:file8.pas (22 / 362.45). Entry count differs from Y2K (2 vs 3). |
| `MULTNODE` | OVL08 | overlay | 18,571 | 8 | 7 / 7 | HIGH | Strings: 88; top donor rgy2k:multnode.pas (54 / 682.81). |
| `OFFLINE` | OVL09 | overlay | 14,359 | 9 | 3 / 3 | HIGH | Strings: 47; top donor rgy2k:offline.pas (32 / 474.1). |
| `MENUS3` | OVL10 | overlay | 1,397 | 10 | 1 / 1 | MATCHED | No strings. One entry; only MENUS calls it; byte-matched to `menus3.pas`. **Patch:** `dochangemenu(...; mstr:astr)` value param; needs COMMON layout without `dktoday/uktoday`. |
| `TIMEBANK` | OVL11 | overlay | 2,230 | 11 | 2 / 2 | HIGH | Strings: 21; top donor rgy2k:timebank.pas (15 / 247.88). |
| `ARCHIVE2` | OVL12 | overlay | 12,846 | 12 | 1 / 1 | HIGH | Strings: 55; top donor rgy2k:archive2.pas (41 / 556.57). |
| `ARCHIVE3` | OVL13 | overlay | 4,058 | 13 | 1 / 1 | HIGH | Strings: 25; top donor rgy2k:archive3.pas (19 / 269.04). |
| `FILE13` | OVL14 | overlay | 1,151 | 14 | 1 / 1 | MATCHED | Strings: 5; top donor rgy2k:file13.pas (3 / 39.02). **Patch:** unit vars hoisted to interface (so `/GP` publishes them); `uses file0, file2` (no file1); `'Error sorting files!'`; depends on `ulfrec.date:string[8]`. |
| `FILE5` | OVL15 | overlay | 10,778 | 15 | 2 / 2 | HIGH | Strings: 56; top donor rgy2k:file5.pas (29 / 320.34). |
| `MENUS4` | OVL16 | overlay | 709 | 16 | 1 / 1 | HIGH | Strings: 8; top donor rgy2k:menus4.pas (5 / 78.6). |
| `MAIL5` | OVL17 | overlay | 12,996 | 17 | 6 / 8 | HIGH | Strings: 65; top donor rgy2k:mail5.pas (45 / 525.51). Entry count differs from Y2K (6 vs 8). |
| `MAIL6` | OVL18 | overlay | 3,769 | 18 | 5 / 5 | HIGH | Strings: 17; top donor rgy2k:mail6.pas (7 / 127.03). |
| `MSGPACK` | OVL19 | overlay | 1,722 | 19 | 1 / 1 | MATCHED | One string, "Error renaming temp files while packing."; byte-matched to `msgpack.pas`. **Patch:** `sysoplog('Error renaming temp files while packing.')` (capital E). |
| `SYSOP11` | OVL20 | overlay | 2,323 | 20 | 3 / 3 | HIGH | Strings: 17; top donor rgy2k:sysop11.pas (7 / 93.28). |
| `SYSOP10` | OVL21 | overlay | 8,369 | 21 | 2 / 2 | HIGH | Strings: 68; top donor rgy2k:sysop10.pas (58 / 735.85). |
| `SYSOP9` | OVL22 | overlay | 9,962 | 22 | 1 / 1 | HIGH | Strings: 78; top donor rgy2k:sysop9.pas (63 / 758.79). |
| `SYSOP8` | OVL23 | overlay | 14,409 | 23 | 1 / 1 | MEDIUM | Strings hit both `rg_mcfg.pas` (92) and `sysop8.pas` (91). In rgy2k `rg_mcfg.pas` is a copy whose header says "Unit X", so the unit is SYSOP8. |
| `SYSOP7` | OVL24 | overlay | 10,607 | 24 | 1 / 1 | HIGH | Strings: 84; top donor rgy2k:sysop7.pas (68 / 885.72). |
| `SYSOP7M` | OVL25 | overlay | 2,150 | 25 | 1 / 1 | HIGH | Strings: 22; top donor rgy2k:sysop7m.pas (20 / 230.32). |
| `SYSOP6` | OVL26 | overlay | 7,709 | 26 | 1 / 1 | HIGH | Strings: 71; top donor rgy2k:sysop6.pas (48 / 664.95). |
| `SYSOP2` | OVL27 | overlay | 1,895 | 27 | 1 / 1 | MEDIUM | Top hits are imp71 SYSOP2 (4) and rgy2k `sysop2.pas` (2). The SYSOP2x submenus call it as the dispatcher. |
| `MAINT` | OVL28 | overlay | 9,094 | 28 | 4 / 4 | HIGH | Strings: 46; top donor rgy2k:maint.pas (41 / 474.18). |
| `AUTOMSG` | OVL29 | overlay | 1,952 | 29 | 3 / 3 | HIGH | Strings: 11; top donor rgy2k:automsg.pas (10 / 126.27). |
| `VOTE` | OVL30 | overlay | 5,554 | 30 | 7 / 9 | HIGH | Strings: 22; top donor rgy2k:vote.pas (13 / 173.98). Entry count differs from Y2K (7 vs 9). |
| `SYSOP2M` | OVL31 | overlay | 992 | 31 | 1 / 1 | HIGH | Strings: 11; top donor rgy2k:sysop2m.pas (5 / 112.24). |
| `SYSOP2L` | OVL32 | overlay | 4,453 | 32 | 1 / 1 | HIGH | Strings: 41; top donor rgy2k:sysop2l.pas (22 / 266.51). |
| `SYSOP21` | OVL33 | overlay | 834 | 33 | 1 / 1 | MATCHED | Strings: 5; top donor rgy2k:sysop21.pas (3 / 33.76). **Patch:** `getsecrange(editing:astr; ...)` value param. |
| `SYSOP2J` | OVL34 | overlay | 7,081 | 34 | 1 / 1 | HIGH | Strings: 108; top donor rgy2k:sysop2j.pas (59 / 1006.92). |
| `SYSOP2I` | OVL35 | overlay | 1,412 | 35 | 1 / 1 | HIGH | Strings: 18; top donor rgy2k:sysop2i.pas (16 / 345.65). |
| `SYSOP2H` | OVL36 | overlay | 3,263 | 36 | 1 / 1 | HIGH | Strings: 33; top donor rgy2k:sysop2h.pas (13 / 166.58). |
| `NODELIST` | OVL37 | overlay | 7,573 | 37 | 6 / 4 | MEDIUM | 6 entries vs 4 in Y2K; string hits 1996-specific. |
| `SYSOP2G` | OVL38 | overlay | 4,564 | 38 | 1 / 1 | HIGH | Strings: 35; top donor rgy2k:sysop2g.pas (31 / 451.86). |
| `SYSOP2F` | OVL39 | overlay | 2,266 | 39 | 1 / 1 | HIGH | Strings: 24; top donor rgy2k:sysop2f.pas (11 / 186.18). |
| `SYSOP2E` | OVL40 | overlay | 3,886 | 40 | 1 / 1 | HIGH | Strings: 37; top donor rgy2k:sysop2e.pas (24 / 475.45). |
| `SYSOP2D` | OVL41 | overlay | 4,257 | 41 | 1 / 1 | HIGH | Strings: 36; top donor rgy2k:sysop2d.pas (19 / 332.0). |
| `SYSOP2C` | OVL42 | overlay | 2,278 | 42 | 1 / 1 | HIGH | Strings: 26; top donor rgy2k:sysop2c.pas (23 / 445.07). |
| `SYSOP2B` | OVL43 | overlay | 6,067 | 43 | 1 / 1 | HIGH | Strings: 77; top donor rgy2k:sysop2b.pas (66 / 1018.9). |
| `SYSOP2K` | OVL44 | overlay | 15,614 | 44 | 1 / 1 | HIGH | Strings: 179; top donor rgy2k:sysop2k.pas (94 / 1071.57). |
| `BULLETIN` | OVL45 | overlay | 5,231 | 45 | 5 / 4 | HIGH | 5 entries vs 4 in Y2K. |
| `MAIL7` | OVL46 | overlay | 1,754 | 46 | 2 / 2 | MEDIUM | No donor string hits; "Change message base" menu; entries `mbaselist`/`mbasechange` match `mail7.pas`. |
| `MAIL1` | OVL47 | overlay | 24,229 | 47 | 2 / 3 | HIGH | Strings: 93; top donor rgy2k:mail1.pas (66 / 866.88). Entry count differs from Y2K (2 vs 3). |
| `SYSOP2A` | OVL48 | overlay | 5,511 | 48 | 1 / 1 | HIGH | Strings: 59; top donor rgy2k:sysop2a.pas (38 / 608.58). |
| `SYSOP1` | OVL49 | overlay | 8,777 | 49 | 2 / 2 | HIGH | Strings: 77; top donor rgy2k:sysop1.pas (65 / 820.59). |
| `FILE1` | OVL50 | overlay | 18,746 | 50 | 14 / 18 | HIGH | Strings: 124; top donor rgy2k:file1.pas (91 / 1280.34). Entry count differs from Y2K (14 vs 18). |
| `FILE6` | OVL51 | overlay | 11,293 | 51 | 7 / 9 | HIGH | Strings: 48; top donor rgy2k:file6.pas (36 / 473.11). Entry count differs from Y2K (7 vs 9). |
| `FILE12` | OVL52 | overlay | 9,000 | 52 | 5 / 6 | HIGH | Strings: 74; top donor rgy2k:file12.pas (60 / 900.35). Entry count differs from Y2K (5 vs 6). |
| `ARCHIVE1` | OVL53 | overlay | 9,225 | 53 | 10 / 10 | HIGH | Strings: 69; top donor rgy2k:archive1.pas (40 / 518.15). |
| `ARCVIEW` | OVL54 | overlay | 6,791 | 54 | 3 / 6 | HIGH | Strings: 11; top donor rgy2k:arcview.pas (5 / 43.04). Entry count differs from Y2K (3 vs 6). |
| `FILE14` | OVL55 | overlay | 1,753 | 55 | 3 / 3 | MATCHED | Strings: 6; top donor rgy2k:file14.pas (5 / 35.28). **Patch:** `getgifspecs(fn:astr; ...)` and `dogifspecs(fn:astr)` value params. |
| `FILE11` | OVL56 | overlay | 9,701 | 56 | 10 / 11 | HIGH | Strings: 21; top donor rgy2k:file11.pas (12 / 156.63). Entry count differs from Y2K (10 vs 11). |
| `MENUS2` | OVL57 | overlay | 7,830 | 57 | 5 / 5 | HIGH | Strings: 16; top donor rgy2k:menus2.pas (14 / 172.06). |
| `FILE10` | OVL58 | overlay | 9,472 | 58 | 2 / 2 | HIGH | Strings: 73; top donor rgy2k:file10.pas (54 / 746.8). |
| `SYSOP3` | OVL59 | overlay | 29,634 | 59 | 4 / 5 | HIGH | Strings: 246; top donor rgy2k:sysop3.pas (204 / 2375.78). Entry count differs from Y2K (4 vs 5). |
| `CUSER` | OVL60 | overlay | 13,178 | 60 | 1 / 1 | HIGH | Strings: 101; top donor rgy2k:cuser.pas (64 / 1064.37). |
| `FILE9` | OVL61 | overlay | 3,904 | 61 | 5 / 6 | HIGH | Strings: 13; top donor rgy2k:file9.pas (8 / 85.94). Entry count differs from Y2K (5 vs 6). |
| `BOOT` | OVL62 | overlay | 8,695 | 62 | 1 / 3 | HIGH | 1 entry vs 3 in Y2K; init/config code. |
| `SCRIPT` | OVL63 | overlay | 6,459 | 63 | 3 / 3 | HIGH | Strings: 12; top donor rgy2k:script.pas (11 / 181.68). |
| `USER` | OVL64 | overlay | 3,933 | 64 | 6 / 6 | HIGH | Strings: 10; top donor rgy2k:user.pas (5 / 65.74). |
| `SHORTMSG` | OVL65 | overlay | 766 | 65 | 2 / 2 | MATCHED | No donor string hits; 2 entries (ssm/rsm); `smf` file var; byte-matched. **Patch:** `ssm(dest:integer; s:astr)` value param; no `uses doors`; `if (ioresult <> 0) then rewrite(smf)`. |
| `DOORS` | OVL66 | overlay | 10,340 | 66 | 1 / 1 | HIGH | Strings: 30; top donor rgy2k:doors.pas (29 / 277.01). |
| `EVENT` | OVL67 | overlay | 1,168 | 67 | 4 / 5 | MATCHED | No donor string hits. 4 entries; callers are WFCMENU, SYSCHAT, MAINT, DOORS and LOGON. Byte-matched. **Patch:** interface is `sysopavailable, checkpreeventtime, checkeventtime, checkevents`; `checkeventday` is private (near-called). |
| `EXECBAT` | OVL68 | overlay | 1,843 | 68 | 5 / 4 | MEDIUM | "@echo off" string; 5 entries vs 4 in Y2K interface. Needs EXECWIN.OBJ + real MYIO. |
| `FILE2` | OVL69 | overlay | 848 | 69 | 2 / 2 | MATCHED | No strings; copy/move file pair; byte-matched. **Patch:** value `srcname,destname:astr`; `uses` drops `dffix`/`file0`; no `r:real`; `filesize(src) >= diskfree(ExtractDriveNumber(destname))` (operand order). |
| `SYSOP4` | OVL70 | overlay | 5,737 | 70 | 2 / 2 | HIGH | Strings: 27; top donor rgy2k:sysop4.pas (20 / 167.41). |
| `FILE0` | OVL71 | overlay | 6,494 | 71 | 18 / 18 | HIGH | 18 entries = Y2K interface count; routine order differs from Y2K past `initfileboard`. Names for `isgifdesc/isgifext/recno/nrecno` were proven by the FILE14/FILE13/FILE3 call sites. |
| `COMMON3` | OVL72 | overlay | 3,065 | 72 | 12 / 12 | MEDIUM | "Blank string?" prompt; only COMMON calls it; 12 entries = Y2K `common3.pas` interface. |
| `COMMON1` | OVL73 | overlay | 2,037 | 73 | 7 / 10 | MEDIUM | Strings: 7; top donor rgy2k:common1.pas (5 / 87.43). Entry count differs from Y2K (7 vs 10). |
| `TIMEFUNC` | OVL74 | overlay | 2,134 | 74 | 8 / 9 | MATCHED | Calls only SYSTEM/DOS; every unit calls it; 8 entries = `timefunc.pas` minus `ToDate8`. Byte-matched. **Patch:** donor minus `ToDate8`; `pdt2dat(var pdt:longint; var dow:byte)`; `date2pd(sdate:string)` value param; 2-digit years (`inc(dt.year,1900)`, `str(dt.year-1900,s2)`, `s2:string[2]`). |
| `MYIO` | OVL75 | overlay | 4,030 | 75 | 8 / 15 | MEDIUM | Calls SYSTEM/CRT only; COMMON2/WFCMENU call it. 8 entries vs 15 in Y2K `myio.pas`, so the 1996 MYIO is substantially smaller. |

## Lineage: Telegard 2.5 → Renegade 05-11-96 → Telegard 3.01

| Aspect | Telegard 2.5 (`ex_tgsrc`) | Renegade 05-11-96 (this binary) | Telegard 3.01 (`telegard301-decomp`) |
|---|---|---|---|
| Switches | Source headers `{$A+,B+,D-,E+,F+,I+,L+,N-,O+,R-,S+,V-}` (B+, I+, S+); compiler not verified | TP 7.00 retail; `/$G+ /$I-`; donor headers `B-`, `I-`, `S+` | TP 7.00 retail; `$B+`, `$G-`, `$S-` |
| RTL linked | SYSTEM, CRT, DOS, OVERLAY | SYSTEM, CRT (1,568 B), DOS (1,328 B), OVERLAY (1,872 B) | SYSTEM, CRT (0x620), DOS (0x570), OVERLAY (0x750) |
| Resident user units | COMMON (non-overlayable in `BBS.PAS`) | COMMON, SPAWNO, MENUS, FILE3, IS286 | COMMON, STRUTIL, MENUS, BBSUTIL, EVENTS, BASECODE, SPAWNO, SYSOPLOG, TIMEJUNK, FOSSIL |
| Overlays | `{$O ...}` list in `BBS.PAS` | 76 | 58 |
| Swap/exec | EXECSWAP | SPAWNO v4.10 (resident) | SPAWNO (resident) |
| Shared unit names | FILE0–FILE14, MAIL0–MAIL9, SYSOP1–11, SYSOP2A–Z, SYSOP21, MENUS–MENUS4, COMMON1–3, ARCHIVE1–3, WFCMENU, NEWUSERS, CUSER, DOORS, EXECBAT, MSGPACK, MYIO, LOGON1/2 | Keeps TG2.5's FILEx/MAILx/SYSOP2x/MENUSx/ARCHIVEx/COMMONx naming; LOGON1/2 merged into LOGON; MAIL2 → EMAIL; adds MULTNODE, OFFLINE, TIMEBANK, VOTE, NODELIST, BULLETIN, BOOT, SCRIPT, USER, EVENT, SHORTMSG, TIMEFUNC, SYSCHAT, AUTOMSG, ARCVIEW | Re-split: COMMON1–3, WFCMENU, NEWUSERS, LOGON1/2, SYSOP1–11, SYSOP2, SYSOP21, CUSER, DOORS, AUTOMSG, SHORTMSG, ARCVIEW, NODELIST, SCRIPT, MISC1/MISCX, CRC32; new MSGBASE/JAM/SQUISH/QWK/FILEQUE/LANGUAGE stack |

**Takeaways:**

- Renegade 05-11 is a midpoint between TG2.5 and the Y2K source. Its unit set and routine bodies are already Y2K-shaped: 12 units byte-match the Y2K source with only small patches. Its conventions are still 1996: value string params, 2-digit years, narrower records.
- Telegard 3.01 (June 1996) is the same toolchain and RTL set, with SPAWNO resident too. It reorganised the codebase more heavily, so it gives toolchain and RTL confirmation, not source donors.

## Matched units

```
IS286 SPAWNO TIMEFUNC FILE2 SHORTMSG SYSOP21 FILE13 FILE3 FILE14 EVENT MENUS3 MSGPACK
```

gate: 12 units, 27/27 routines, 17,501/17,501 bytes. The fail-test mutation in `SPAWNO.init_SPAWNO` was detected.

## Callee stubs (not matched; compile context only)

These files are the donor interface plus `{@stub}` bodies. Callers compile against them, and the gate skips them (`wip = true`).

- `src/COMMON.PAS`
- `src/MYIO.PAS` (Y2K interface; the real 1996 MYIO has 8 entries)
- `src/FILE0.PAS`, `src/FILE1.PAS`, `src/FILE11.PAS`
- `src/MAIL0.PAS`

COMMON's interface is the real Y2K interface with the `dktoday/uktoday` removal. Its `{$I records.pas}` is the Y2K `RECORDS.PAS` with only the `ulfrec.date` patch.

## Next batches

1. **Records reconstruction (unlocks the most).**
   - Patch `userrec.sflags` to 1 byte; decide the 3 dropped `suflags` from SYSOP3/CUSER flag menus.
   - Rebuild `generalrec` with `string[40]` paths from the `DS:3462` base and the general-ref census.
   - Validate `validationrec` (0x37 B, `validation['A']` ≈ `DS:4FD9`).
   - This unblocks MENUS4, whose only code delta is a value `pw` param, plus the SYSOP2x editors (SYSOP2A–M, 1 entry each), SYSOP3 and CUSER.
2. **Small overlays with Y2K-equal entry counts:**
   - SYSOP2M (992 B), MENUS4 (709 B), SYSOP2J/H/G…, TIMEBANK (2,230 B), AUTOMSG (1,952 B), SYSOP11 (2,323 B), SYSOP4, FILE10.
   - Expect value-param and `uses`-trim patches only.
3. **COMMON3** (12/12 entries; `inputdefault`/`inu`/`ini`/`input…`). Names need assigning by entry order.
4. **EXECBAT.** Needs `EXECWIN.OBJ` from the donor tree and a real 1996 MYIO interface. 5 entries vs 4.
5. **MYIO rewrite** to the 1996 8-entry interface. Then name its callers' targets so COMMON2/WFCMENU can follow.
6. **Callee naming in COMMON.** About 40 COMMON entry names are assigned so far. Continuing to name them by call site (as for `date/daynum/timer/intime/value`) lowers the cost of every overlay.
