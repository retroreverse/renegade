# Renegade BBS 05-11-96 (`v5-11Exp`)

## What This Is

Complete, byte-exact 16-bit MS-DOS Turbo Pascal source reconstruction of **Renegade BBS 05-11-96 (`v5-11Exp`)** (`RENEGADE.EXE` + `RENEGADE.OVR`, 82/82 non-RTL units). The rebuilt binaries are 100% SHA-256 bit-identical to the original 1996-05-11 release.

## Repository Layout

- `src/` — Reconstructed Turbo Pascal 7.0 source files (`.PAS` / `.INC`) and linked `.OBJ` helpers (`CRC32.OBJ`, `EXECWIN.OBJ`, `SPAWNTP.OBJ`).
- `BUILD.BAT` — Standalone MS-DOS / FreeDOS / DOSBox build script (outputs to `BUILD\`).
- `docs/` — Reconstruction documentation (`UNIT_MAP.md`, `LINEAGE_MAP.md`).
- `re/` — Reverse-engineering metadata (`units.toml`, `symbols.toml`, `dseg.toml`).
- `exhume.toml` & `matched.txt` — Automated verification configuration and matched unit list.

## Toolchain
- **Compiler:** Borland Turbo Pascal 7.0 retail (Oct 30, 1992, `TPC.EXE` + `TURBO.TPL`)
- **Switches:** `/B /L /$G+ /$I-`

## Building Under DOS
Ensure Turbo Pascal 7.0 retail (`TPC.EXE` and `TURBO.TPL`) is on your `PATH` (or set `TPC=C:\TP7\TPC.EXE`), then run from this directory:

```dos
BUILD.BAT
```

Outputs are written to `BUILD\RENEGADE.EXE` and `BUILD\RENEGADE.OVR` (or pass a custom output directory: `BUILD.BAT OUT`).

## Verification (`cmp -s 0`)
Both rebuilt binaries are 100% SHA-256 bit-identical to the original 1996-05-11 release:

| Binary | Size | SHA-256 | Status |
|---|---:|---|---|
| `RENEGADE.EXE` | 86,784 B | `1808ac401491cf57498e2289e194716bc80b3fae5254bfc5e5e7d20db269ce8e` | **Byte-exact (`cmp -s 0`)** |
| `RENEGADE.OVR` | 583,587 B | `9f3bae409cca8a7318ef84eac069b7079956cf262d6fec1009ac387efb871982` | **Byte-exact (`cmp -s 0`)** |

## Documentation
- [docs/UNIT_MAP.md](docs/UNIT_MAP.md)
- [docs/LINEAGE_MAP.md](docs/LINEAGE_MAP.md)

## Running the Rebuilt Binaries

The original DOS distribution archive (`rg0511f.zip` (351,249 B, full installer) and `rgd05-11.zip` (151,111 B, docs & BNU FOSSIL)) is attached to this repository's **GitHub Releases** so you have all default menus, data files, ANSI screens, and documentation needed to run the BBS. Extract the original archive into a DOS / DOSBox directory and replace the `.EXE` / `.OVR` files with the freshly compiled binaries from `BUILD\`.

## Lineage & Source Provenance

- **BBS Lineage:** WWIV / Telegard lineage (`WWIV -> Telegard 2.5 -> Renegade BBS`)
- **Surviving Original / Donor Source:** Later released Renegade source (`Renegade Y2K` / `v1.19`) plus ancestor/sibling source (`Telegard 2.5`, `Iniquity 2.6`, `Impulse 7.1`)
- **Original vs. Reconstructed Coverage:** 73 / 85 units (**85.9%**) match surviving Renegade / Telegard-lineage source; the remaining 12 / 85 units (**14.1%**) were reconstructed directly from the 05-11-96 binary (see [`docs/LINEAGE_MAP.md`](docs/LINEAGE_MAP.md) for the full unit-by-unit breakdown).

## Preservation & Rights Disclaimer

I claim **no ownership, copyright, or rights of any kind** over this software or this reconstructed source code. All rights remain with the original author(s) and rights holder(s).

This full decompilation is shared solely for historical preservation, education, bug fixing, and keeping decades-old software running on modern systems where the original source code is no longer publicly available. With modern LLMs, anyone can already decompile legacy binaries like this on their own—by sharing the finished reconstruction, I hope to save others from repeating the exact same compute-heavy experiments, wasting time, money, and electricity, and driving up power and GPU prices for everyone else.

- **If you are the original rights holder and lost your source code:** You are completely free to take this reconstruction and make it your own.
- **If you are the original rights holder and do not want this code hosted here:** Please contact me and I will gladly remove the reconstructed source code right away. If removed, I will replace it with a deterministic decompiler and script pipeline so that anyone who already owns an original binary can regenerate the code locally without needing an LLM—avoiding the wasted power, money, time, and hardware/energy cost of repeating the work.
