# Renegade 05-11-94 — Lineage Donor Map

## Donor Source Corpus
- **rgy2k**: `<bbs-lineage>/src_work/RENEGADE__rgy2ksrc` — top directives: `{$A+,B-,D-,E-,F+,I-,L-,N-,O+,R-,S+,V-}` (78), `{$A+,B-,D-,E-,F+,I-,L-,N-,O+,R-,S-,V-}` (4), `{$A-,B-,D-,E-,F+,G+,I-,L-,N-,O+,P+,Q-,R-,S-,T-,V-,X+}` (2), `{$A+,B-,D-,E-,F+,I-,L-,N-,O-,R-,S-,V-}` (1), `{$A+,B-,D-,E-,F+,I-,L-,N-,O+,R-,S-,V-,X-}` (1)
- **tg25**: `<bbs-lineage>/ex_tgsrc` — top directives: `{$A+,B+,D-,E+,F+,I+,L+,N-,O+,R-,S+,V-}` (83), `{$I-}` (6), `{$I+}` (5), `{$A+,B+,D-,E+,F+,I+,L-,N-,O+,R-,S+,V-}` (4), `{$A+,B+,D-,E+,F+,I+,L+,N-,O-,R-,S+,V-}` (3)
- **inq26**: `<bbs-lineage>/src_work/INIQUITY__inq26src` — top directives: `{$F-,A+,O+,G+,R-,S+,I+,Q-,V-,B-,X+,T-,P-,D-,L-,N-,E+}` (60), `{$I-}` (19), `{$I+}` (15), `{$F-,A+,O+,G+,R-,S+,I+,Q-,V-,B-,X+,T-,P-,N-,E+}` (9), `{$D+,L+}` (2)
- **imp71**: `<bbs-lineage>/src_work/IMPULSE__imp71src` — top directives: `{$A+,B+,F+,I+,L+,O+,R-,S-,V-}` (44), `{$A+,B+,D-,E+,F+,I+,L+,N-,O+,R-,S-,V-}` (12), `{$I-}` (9), `{$I+}` (9), `{$A+,B+,E+,F+,I+,L+,N-,O+,R-,S-,V-}` (6)

## Resident & Main Program Units (5/9 with donor hits)

| Unit | Size | Strs | Suggested | Top Donor Units (hits / score) |
|------|-----:|-----:|-----------|--------------------------------|
| `RENEGADE` | 4,016 | 26 | `RENEGADE` | `rgy2k:RENEGADE__rgy2ksrc/renegade.pas` (16 / 158.54), `tg25:BBS.PAS` (5 / 51.36), `imp71:IMPULSE__imp71src/MENUS2.PAS` (2 / 11.42) |
| `RES00` | 38,720 | 38 | `COMMON` | `rgy2k:RENEGADE__rgy2ksrc/common.pas` (27 / 191.38), `tg25:COMMON.PAS` (7 / 42.55), `imp71:IMPULSE__imp71src/COMMON.PAS` (6 / 39.12) |
| `RES01` | 4,624 | 2 | `—` | — |
| `RES02` | 9,360 | 36 | `MENUS` | `rgy2k:RENEGADE__rgy2ksrc/menus.pas` (29 / 351.62), `tg25:MENUS.PAS` (13 / 118.5), `imp71:IMPULSE__imp71src/MENUS.PAS` (10 / 83.2) |
| `RES03` | 992 | 3 | `—` | `rgy2k:RENEGADE__rgy2ksrc/file3.pas` (1 / 10.42) |
| `RES04` | 1,872 | 0 | `—` | — |
| `RES05` | 1,328 | 0 | `—` | — |
| `RES06` | 1,568 | 0 | `—` | — |
| `RES07` | 144 | 1 | `—` | `rgy2k:RENEGADE__rgy2ksrc/is286.pas` (1 / 25.66) |

## FBOV Overlay Units (68/76 with donor hits)

| Unit | Size | Strs | Suggested | Top Donor Units (hits / score) |
|------|-----:|-----:|-----------|--------------------------------|
| `OVL00` | 10,822 | 21 | `WFCMENU` | `rgy2k:RENEGADE__rgy2ksrc/wfcmenu.pas` (17 / 223.05), `tg25:WFCMENU.PAS` (1 / 10.73), `imp71:IMPULSE__imp71src/WFCMENU.PAS` (1 / 10.73) |
| `OVL01` | 13,524 | 81 | `LOGON` | `rgy2k:RENEGADE__rgy2ksrc/logon.pas` (69 / 936.04), `imp71:IMPULSE__imp71src/LOGON1.PAS` (17 / 255.1), `tg25:LOGON1.PAS` (18 / 248.34) |
| `OVL02` | 3,002 | 15 | `NEWUSERS` | `rgy2k:RENEGADE__rgy2ksrc/newusers.pas` (14 / 151.34), `tg25:NEWUSERS.PAS` (5 / 28.21), `imp71:IMPULSE__imp71src/NEWUSERS.PAS` (4 / 23.71) |
| `OVL03` | 14,038 | 49 | `COMMON2` | `rgy2k:RENEGADE__rgy2ksrc/common2.pas` (43 / 702.74), `tg25:COMMON2.PAS` (8 / 117.96), `imp71:IMPULSE__imp71src/COMMON2.PAS` (6 / 88.67) |
| `OVL04` | 4,660 | 27 | `SYSCHAT` | `rgy2k:RENEGADE__rgy2ksrc/syschat.pas` (24 / 288.71), `tg25:COMMON1.PAS` (12 / 162.72), `imp71:IMPULSE__imp71src/COMMON1.PAS` (3 / 35.04) |
| `OVL05` | 15,708 | 98 | `EMAIL` | `rgy2k:RENEGADE__rgy2ksrc/email.pas` (68 / 906.21), `imp71:IMPULSE__imp71src/MAIL2.PAS` (13 / 203.96), `tg25:MAIL2.PAS` (12 / 195.38) |
| `OVL06` | 10,124 | 41 | `MAIL0` | `rgy2k:RENEGADE__rgy2ksrc/mail0.pas` (29 / 245.95), `rgy2k:RENEGADE__rgy2ksrc/rg_mkm.pas` (8 / 79.19), `tg25:MAIL4.PAS` (2 / 27.33) |
| `OVL07` | 5,789 | 26 | `FILE8` | `rgy2k:RENEGADE__rgy2ksrc/file8.pas` (22 / 362.45), `tg25:FILE8.PAS` (7 / 122.67), `rgy2k:RENEGADE__rgy2ksrc/file6.pas` (2 / 31.69) |
| `OVL08` | 18,571 | 88 | `MULTNODE` | `rgy2k:RENEGADE__rgy2ksrc/multnode.pas` (54 / 682.81), `rgy2k:RENEGADE__rgy2ksrc/tem.pas` (10 / 103.27), `imp71:IMPULSE__imp71src/MAIL3.PAS` (2 / 10.16) |
| `OVL09` | 14,359 | 47 | `OFFLINE` | `rgy2k:RENEGADE__rgy2ksrc/offline.pas` (32 / 474.1), `rgy2k:RENEGADE__rgy2ksrc/mail1.pas` (2 / 28.19), `inq26:INIQUITY__inq26src/src/go/QWKMAIL.PAS` (2 / 17.27) |
| `OVL10` | 1,397 | 0 | `—` | — |
| `OVL11` | 2,230 | 21 | `TIMEBANK` | `rgy2k:RENEGADE__rgy2ksrc/timebank.pas` (15 / 247.88), `tg25:MISC1.PAS` (5 / 59.47), `imp71:IMPULSE__imp71src/TIMEBANK.PAS` (5 / 59.47) |
| `OVL12` | 12,846 | 55 | `ARCHIVE2` | `rgy2k:RENEGADE__rgy2ksrc/archive2.pas` (41 / 556.57), `tg25:ARCHIVE2.PAS` (35 / 433.97), `rgy2k:RENEGADE__rgy2ksrc/archive3.pas` (15 / 187.93) |
| `OVL13` | 4,058 | 25 | `ARCHIVE3` | `rgy2k:RENEGADE__rgy2ksrc/archive3.pas` (19 / 269.04), `rgy2k:RENEGADE__rgy2ksrc/archive2.pas` (15 / 187.93), `tg25:ARCHIVE3.PAS` (14 / 184.92) |
| `OVL14` | 1,151 | 5 | `FILE13` | `rgy2k:RENEGADE__rgy2ksrc/file13.pas` (3 / 39.02), `tg25:FILE13.PAS` (1 / 15.77) |
| `OVL15` | 10,778 | 56 | `FILE5` | `rgy2k:RENEGADE__rgy2ksrc/file5.pas` (29 / 320.34), `tg25:FILE5.PAS` (18 / 183.36), `inq26:INIQUITY__inq26src/src/go/MICRODOS.PAS` (18 / 175.08) |
| `OVL16` | 709 | 8 | `MENUS4` | `rgy2k:RENEGADE__rgy2ksrc/menus4.pas` (5 / 78.6), `tg25:MENUS4.PAS` (2 / 10.46), `rgy2k:RENEGADE__rgy2ksrc/common.pas` (1 / 5.2) |
| `OVL17` | 12,996 | 65 | `MAIL5` | `rgy2k:RENEGADE__rgy2ksrc/mail5.pas` (45 / 525.51), `tg25:MAIL5.PAS` (4 / 72.41), `imp71:IMPULSE__imp71src/MAIL5.PAS` (2 / 38.61) |
| `OVL18` | 3,769 | 17 | `MAIL6` | `rgy2k:RENEGADE__rgy2ksrc/mail6.pas` (7 / 127.03), `tg25:MAIL6.PAS` (3 / 56.49), `imp71:IMPULSE__imp71src/MAIL6.PAS` (3 / 56.49) |
| `OVL19` | 1,722 | 1 | `—` | — |
| `OVL20` | 2,323 | 17 | `SYSOP11` | `rgy2k:RENEGADE__rgy2ksrc/sysop11.pas` (7 / 93.28), `tg25:SYSOP11.PAS` (3 / 35.99), `imp71:IMPULSE__imp71src/SYSOP11.PAS` (2 / 30.47) |
| `OVL21` | 8,369 | 68 | `SYSOP10` | `rgy2k:RENEGADE__rgy2ksrc/sysop10.pas` (58 / 735.85), `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas` (11 / 88.32), `rgy2k:RENEGADE__rgy2ksrc/sysop8.pas` (11 / 88.32) |
| `OVL22` | 9,962 | 78 | `SYSOP9` | `rgy2k:RENEGADE__rgy2ksrc/sysop9.pas` (63 / 758.79), `tg25:SYSOP9.PAS` (37 / 353.19), `imp71:IMPULSE__imp71src/SYSOP9.PAS` (34 / 305.12) |
| `OVL23` | 14,409 | 115 | `RG_MCFG` | `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas` (92 / 1021.69), `rgy2k:RENEGADE__rgy2ksrc/sysop8.pas` (91 / 996.04), `tg25:SYSOP8.PAS` (60 / 569.12) |
| `OVL24` | 10,607 | 84 | `SYSOP7` | `rgy2k:RENEGADE__rgy2ksrc/sysop7.pas` (68 / 885.72), `tg25:SYSOP7.PAS` (43 / 533.64), `imp71:IMPULSE__imp71src/SYSOP7.PAS` (28 / 355.5) |
| `OVL25` | 2,150 | 22 | `SYSOP7M` | `rgy2k:RENEGADE__rgy2ksrc/sysop7m.pas` (20 / 230.32), `tg25:SYSOP7M.PAS` (13 / 134.93), `imp71:IMPULSE__imp71src/SYSOP7M.PAS` (8 / 83.99) |
| `OVL26` | 7,709 | 71 | `SYSOP6` | `rgy2k:RENEGADE__rgy2ksrc/sysop6.pas` (48 / 664.95), `tg25:SYSOP6.PAS` (24 / 251.46), `imp71:IMPULSE__imp71src/SYSOP6.PAS` (24 / 251.46) |
| `OVL27` | 1,895 | 22 | `SYSOP2` | `imp71:IMPULSE__imp71src/SYSOP2.PAS` (4 / 81.78), `rgy2k:RENEGADE__rgy2ksrc/sysop2.pas` (2 / 31.27) |
| `OVL28` | 9,094 | 46 | `MAINT` | `rgy2k:RENEGADE__rgy2ksrc/maint.pas` (41 / 474.18), `tg25:LOGON2.PAS` (5 / 35.81), `tg25:COMMON.PAS` (3 / 30.31) |
| `OVL29` | 1,952 | 11 | `AUTOMSG` | `rgy2k:RENEGADE__rgy2ksrc/automsg.pas` (10 / 126.27), `tg25:MAIL9.PAS` (6 / 82.17), `imp71:IMPULSE__imp71src/MAIL9.PAS` (4 / 55.0) |
| `OVL30` | 5,554 | 22 | `VOTE` | `rgy2k:RENEGADE__rgy2ksrc/vote.pas` (13 / 173.98), `rgy2k:RENEGADE__rgy2ksrc/file5.pas` (1 / 7.98), `rgy2k:RENEGADE__rgy2ksrc/mail0.pas` (1 / 7.98) |
| `OVL31` | 992 | 11 | `SYSOP2M` | `rgy2k:RENEGADE__rgy2ksrc/sysop2m.pas` (5 / 112.24) |
| `OVL32` | 4,453 | 41 | `SYSOP2L` | `rgy2k:RENEGADE__rgy2ksrc/sysop2l.pas` (22 / 266.51), `tg25:SYSOP2FA.PAS` (17 / 182.14), `rgy2k:RENEGADE__rgy2ksrc/sysop5.pas` (4 / 39.79) |
| `OVL33` | 834 | 5 | `SYSOP21` | `rgy2k:RENEGADE__rgy2ksrc/sysop21.pas` (3 / 33.76), `tg25:SYSOP21.PAS` (2 / 25.74), `imp71:IMPULSE__imp71src/SYSOP21.PAS` (2 / 25.74) |
| `OVL34` | 7,081 | 108 | `SYSOP2J` | `rgy2k:RENEGADE__rgy2ksrc/sysop2j.pas` (59 / 1006.92), `imp71:IMPULSE__imp71src/SYSOP2S.PAS` (9 / 86.53), `tg25:SYSOP2S.PAS` (4 / 37.63) |
| `OVL35` | 1,412 | 18 | `SYSOP2I` | `rgy2k:RENEGADE__rgy2ksrc/sysop2i.pas` (16 / 345.65), `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas` (1 / 4.11), `rgy2k:RENEGADE__rgy2ksrc/sysop1.pas` (1 / 4.11) |
| `OVL36` | 3,263 | 33 | `SYSOP2H` | `rgy2k:RENEGADE__rgy2ksrc/sysop2h.pas` (13 / 166.58), `tg25:SYSOP8.PAS` (7 / 57.48), `imp71:IMPULSE__imp71src/SYSOP8.PAS` (7 / 57.48) |
| `OVL37` | 7,573 | 30 | `NODELIST` | `rgy2k:RENEGADE__rgy2ksrc/nodelist.pas` (28 / 307.85), `rgy2k:RENEGADE__rgy2ksrc/sysop2k.pas` (1 / 10.63), `tg25:CUSER.PAS` (1 / 10.63) |
| `OVL38` | 4,564 | 35 | `SYSOP2G` | `rgy2k:RENEGADE__rgy2ksrc/sysop2g.pas` (31 / 451.86), `rgy2k:RENEGADE__rgy2ksrc/sysop1.pas` (6 / 58.52), `tg25:SYSOP1.PAS` (6 / 58.52) |
| `OVL39` | 2,266 | 24 | `SYSOP2F` | `rgy2k:RENEGADE__rgy2ksrc/sysop2f.pas` (11 / 186.18), `imp71:IMPULSE__imp71src/SYSOP2F.PAS` (5 / 54.37), `tg25:SYSOP2F.PAS` (5 / 51.14) |
| `OVL40` | 3,886 | 37 | `SYSOP2E` | `rgy2k:RENEGADE__rgy2ksrc/sysop2e.pas` (24 / 475.45), `tg25:SYSOP2E.PAS` (10 / 116.27), `imp71:IMPULSE__imp71src/SYSOP2E.PAS` (5 / 65.95) |
| `OVL41` | 4,257 | 36 | `SYSOP2D` | `rgy2k:RENEGADE__rgy2ksrc/sysop2d.pas` (19 / 332.0), `tg25:MISC3.PAS` (4 / 45.06), `tg25:SYSOP2D.PAS` (2 / 11.14) |
| `OVL42` | 2,278 | 26 | `SYSOP2C` | `rgy2k:RENEGADE__rgy2ksrc/sysop2c.pas` (23 / 445.07), `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas` (1 / 4.11), `rgy2k:RENEGADE__rgy2ksrc/sysop1.pas` (1 / 4.11) |
| `OVL43` | 6,067 | 77 | `SYSOP2B` | `rgy2k:RENEGADE__rgy2ksrc/sysop2b.pas` (66 / 1018.9), `rgy2k:RENEGADE__rgy2ksrc/boot.pas` (19 / 173.16), `imp71:IMPULSE__imp71src/WFCMENU.PAS` (17 / 155.89) |
| `OVL44` | 15,614 | 179 | `SYSOP2K` | `rgy2k:RENEGADE__rgy2ksrc/sysop2k.pas` (94 / 1071.57), `tg25:SYSOP8.PAS` (3 / 37.91), `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas` (2 / 33.4) |
| `OVL45` | 5,231 | 21 | `BULLETIN` | `rgy2k:RENEGADE__rgy2ksrc/bulletin.pas` (6 / 75.94), `tg25:MISC2.PAS` (5 / 67.51), `rgy2k:RENEGADE__rgy2ksrc/bbslist.pas` (2 / 39.17) |
| `OVL46` | 1,754 | 5 | `—` | — |
| `OVL47` | 24,229 | 93 | `MAIL1` | `rgy2k:RENEGADE__rgy2ksrc/mail1.pas` (66 / 866.88), `tg25:MAIL1.PAS` (21 / 218.93), `rgy2k:RENEGADE__rgy2ksrc/offline.pas` (2 / 28.19) |
| `OVL48` | 5,511 | 59 | `SYSOP2A` | `rgy2k:RENEGADE__rgy2ksrc/sysop2a.pas` (38 / 608.58), `tg25:SYSOP2B.PAS` (17 / 192.49), `imp71:IMPULSE__imp71src/SYSOP2B.PAS` (13 / 131.29) |
| `OVL49` | 8,777 | 77 | `SYSOP1` | `rgy2k:RENEGADE__rgy2ksrc/sysop1.pas` (65 / 820.59), `tg25:SYSOP1.PAS` (53 / 649.36), `imp71:IMPULSE__imp71src/SYSOP1.PAS` (46 / 579.14) |
| `OVL50` | 18,746 | 124 | `FILE1` | `rgy2k:RENEGADE__rgy2ksrc/file1.pas` (91 / 1280.34), `tg25:FILE1.PAS` (42 / 593.13), `rgy2k:RENEGADE__rgy2ksrc/file12.pas` (8 / 111.54) |
| `OVL51` | 11,293 | 48 | `FILE6` | `rgy2k:RENEGADE__rgy2ksrc/file6.pas` (36 / 473.11), `tg25:FILE6.PAS` (10 / 66.46), `imp71:IMPULSE__imp71src/FILE6.PAS` (9 / 61.2) |
| `OVL52` | 9,000 | 74 | `FILE12` | `rgy2k:RENEGADE__rgy2ksrc/file12.pas` (60 / 900.35), `tg25:FILE12.PAS` (29 / 455.83), `imp71:IMPULSE__imp71src/FILE12.PAS` (12 / 185.69) |
| `OVL53` | 9,225 | 69 | `ARCHIVE1` | `rgy2k:RENEGADE__rgy2ksrc/archive1.pas` (40 / 518.15), `tg25:ARCHIVE1.PAS` (32 / 408.47), `tg25:MISC2.PAS` (6 / 45.25) |
| `OVL54` | 6,791 | 11 | `ARCVIEW` | `rgy2k:RENEGADE__rgy2ksrc/arcview.pas` (5 / 43.04), `tg25:FILE4.PAS` (2 / 14.27), `rgy2k:RENEGADE__rgy2ksrc/archive1.pas` (1 / 5.52) |
| `OVL55` | 1,753 | 6 | `FILE14` | `rgy2k:RENEGADE__rgy2ksrc/file14.pas` (5 / 35.28), `tg25:FILE14.PAS` (4 / 26.46), `imp71:IMPULSE__imp71src/FILE14.PAS` (4 / 26.46) |
| `OVL56` | 9,701 | 21 | `FILE11` | `rgy2k:RENEGADE__rgy2ksrc/file11.pas` (12 / 156.63), `tg25:FILE11.PAS` (5 / 67.36), `imp71:IMPULSE__imp71src/FILE11.PAS` (2 / 28.31) |
| `OVL57` | 7,830 | 16 | `MENUS2` | `rgy2k:RENEGADE__rgy2ksrc/menus2.pas` (14 / 172.06), `rgy2k:RENEGADE__rgy2ksrc/menus.pas` (5 / 33.56), `tg25:MENUS2.PAS` (3 / 29.43) |
| `OVL58` | 9,472 | 73 | `FILE10` | `rgy2k:RENEGADE__rgy2ksrc/file10.pas` (54 / 746.8), `tg25:FILE10.PAS` (26 / 342.45), `imp71:IMPULSE__imp71src/FILE10.PAS` (23 / 301.73) |
| `OVL59` | 29,634 | 246 | `SYSOP3` | `rgy2k:RENEGADE__rgy2ksrc/sysop3.pas` (204 / 2375.78), `tg25:SYSOP3.PAS` (84 / 902.41), `imp71:IMPULSE__imp71src/SYSOP3.PAS` (80 / 863.22) |
| `OVL60` | 13,178 | 101 | `CUSER` | `rgy2k:RENEGADE__rgy2ksrc/cuser.pas` (64 / 1064.37), `tg25:CUSER.PAS` (15 / 188.49), `imp71:IMPULSE__imp71src/CUSER.PAS` (6 / 90.1) |
| `OVL61` | 3,904 | 13 | `FILE9` | `rgy2k:RENEGADE__rgy2ksrc/file9.pas` (8 / 85.94), `imp71:IMPULSE__imp71src/FILE9.PAS` (3 / 27.14), `tg25:FILE9.PAS` (3 / 25.03) |
| `OVL62` | 8,695 | 67 | `BOOT` | `rgy2k:RENEGADE__rgy2ksrc/boot.pas` (61 / 690.31), `rgy2k:RENEGADE__rgy2ksrc/sysop2b.pas` (17 / 154.57), `imp71:IMPULSE__imp71src/WFCMENU.PAS` (17 / 147.83) |
| `OVL63` | 6,459 | 12 | `SCRIPT` | `rgy2k:RENEGADE__rgy2ksrc/script.pas` (11 / 181.68), `tg25:MISC4.PAS` (5 / 72.65), `imp71:IMPULSE__imp71src/MISC4.PAS` (4 / 62.88) |
| `OVL64` | 3,933 | 10 | `USER` | `rgy2k:RENEGADE__rgy2ksrc/user.pas` (5 / 65.74) |
| `OVL65` | 766 | 0 | `—` | — |
| `OVL66` | 10,340 | 30 | `DOORS` | `rgy2k:RENEGADE__rgy2ksrc/doors.pas` (29 / 277.01), `tg25:DOORS.PAS` (18 / 118.47), `imp71:IMPULSE__imp71src/DOORS.PAS` (10 / 99.91) |
| `OVL67` | 1,168 | 0 | `—` | — |
| `OVL68` | 1,843 | 1 | `—` | `rgy2k:RENEGADE__rgy2ksrc/execbat.pas` (1 / 6.44), `tg25:BB.PAS` (1 / 6.44), `tg25:TA2Z.PAS` (1 / 6.44) |
| `OVL69` | 848 | 0 | `—` | — |
| `OVL70` | 5,737 | 27 | `SYSOP4` | `rgy2k:RENEGADE__rgy2ksrc/sysop4.pas` (20 / 167.41), `tg25:SYSOP4.PAS` (18 / 156.73), `rgy2k:RENEGADE__rgy2ksrc/archive1.pas` (2 / 16.21) |
| `OVL71` | 6,494 | 24 | `FILE0` | `rgy2k:RENEGADE__rgy2ksrc/file0.pas` (14 / 243.66), `tg25:FILE0.PAS` (3 / 60.07), `imp71:IMPULSE__imp71src/FILE0.PAS` (3 / 60.07) |
| `OVL72` | 3,065 | 1 | `—` | `rgy2k:RENEGADE__rgy2ksrc/common3.pas` (1 / 10.42) |
| `OVL73` | 2,037 | 7 | `COMMON1` | `rgy2k:RENEGADE__rgy2ksrc/common1.pas` (5 / 87.43), `tg25:COMMON1.PAS` (1 / 11.27) |
| `OVL74` | 2,134 | 0 | `—` | — |
| `OVL75` | 4,030 | 0 | `—` | — |

## Top Routine Anchors (for Direct Drop-In & Diff)

### `RENEGADE` (program, 4,016 B) → suggested `RENEGADE`
- `rgy2k:RENEGADE__rgy2ksrc/renegade.pas:L133-386` **`MenuExec`** (11 hits) — `is MISSING.  Loaded MAIN.MNU instead`; `User logging in.`
- `rgy2k:RENEGADE__rgy2ksrc/renegade.pas:L71-132` **`errorHandle`** (7 hits) — `^8*>>^7 Runtime error`; `^8System malfunction.`
- `tg25:BBS.PAS:L57-136` **`ErrorHandle`** (3 hits) — `Critical Error Log file - Contains s`; `critical.err`
- `imp71:IMPULSE__imp71src/MENUS2.PAS:L166-260` **`readin`** (2 hits) — `global.mnu`; `FIRSTCMD`
- `rgy2k:RENEGADE__rgy2ksrc/boot.pas:L77-456` **`findbadpaths`** (2 hits) — `sysop.log`; `templog.`
- `rgy2k:RENEGADE__rgy2ksrc/maint.pas:L454-622` **`DailyMaint`** (2 hits) — `sysop.log`; `templog.`

### `RES00` (resident, 38,720 B) → suggested `COMMON`
- `rgy2k:RENEGADE__rgy2ksrc/common.pas:L3986-4204` **`MCI`** (8 hits) — `Forwarded -`; `afternoon`
- `rgy2k:RENEGADE__rgy2ksrc/common.pas:L2139-2279` **`getkey`** (2 hits) — `Inactivity timeout at`; `timedout`
- `rgy2k:RENEGADE__rgy2ksrc/boot.pas:L77-456` **`findbadpaths`** (3 hits) — `multnode.dat`; `users.dat`
- `rgy2k:RENEGADE__rgy2ksrc/common.pas:L1416-1438` **`changefileboard`** (3 hits) — `Password:`; `File base`

### `RES02` (resident, 9,360 B) → suggested `MENUS`
- `rgy2k:RENEGADE__rgy2ksrc/menus.pas:L431-797` **`semicmd`** (19 hits) — `You must read all of the messages in`; `Is this to be a private message?`
- `tg25:MENUS.PAS:L291-551` **`semicmd`** (11 hits) — `* Message base edit`; `* Protocol editor`
- `imp71:IMPULSE__imp71src/MENUS.PAS:L360-677` **`semicmd`** (8 hits) — `* Message base edit`; `* File base edit`
- `rgy2k:RENEGADE__rgy2ksrc/menus.pas:L280-370` **`mainmenuhandle`** (3 hits) — `You must read all of the messages in`; `^3[Time Left:`
- `rgy2k:RENEGADE__rgy2ksrc/menus.pas:L394-423` **`domenuexec`** (2 hits) — `Insufficient clearence for this comm`; `Invalid command.`
- `rgy2k:RENEGADE__rgy2ksrc/menus2.pas:L19-163` **`readin`** (5 hits) — `RIGHT_ARROW`; `DOWN_ARROW`

### `OVL00` (overlay, 10,822 B) → suggested `WFCMENU`
- `rgy2k:RENEGADE__rgy2ksrc/wfcmenu.pas:L704-1205` **`chkevents`** (13 hits) — `Modem off hook in preparation for ev`; `Modem off hook - paging SysOp`

### `OVL01` (overlay, 13,524 B) → suggested `LOGON`
- `rgy2k:RENEGADE__rgy2ksrc/logon.pas:L634-997` **`getuser`** (43 hits) — `This time window allows certain othe`; `: Attempt to access system when lock`
- `imp71:IMPULSE__imp71src/LOGON1.PAS:L378-605` **`getuser`** (14 hits) — `restricted to the following hours ON`; `You can only log on once per day.`
- `tg25:LOGON1.PAS:L312-578` **`getuser`** (13 hits) — `restricted to the following hours ON`; `You can only log on once per day.`
- `rgy2k:RENEGADE__rgy2ksrc/logon.pas:L338-466` **`getpws`** (10 hits) — `: Attempt to access system when lock`; `* Illegal logon attempt! Tried:`
- `rgy2k:RENEGADE__rgy2ksrc/logon.pas:L514-633` **`doshuttle`** (8 hits) — `You have not been validated yet.`; `* Illegal Shuttle Logon attempt`
- `rgy2k:RENEGADE__rgy2ksrc/logon.pas:L68-222` **`NextItem`** (9 hits) — `}{Live free or die!}{}{Everything!}`; `Attempting IEMSI negotiation ...`

### `OVL02` (overlay, 3,002 B) → suggested `NEWUSERS`
- `rgy2k:RENEGADE__rgy2ksrc/newusers.pas:L123-224` **`p2`** (6 hits) — `You must now send a newuser applicat`; `Saving new user information ...`
- `rgy2k:RENEGADE__rgy2ksrc/newusers.pas:L26-46` **`showstuff`** (3 hits) — `* Illegal newuser password:`; `nonewusr`
- `rgy2k:RENEGADE__rgy2ksrc/newusers.pas:L225-279` **`newuser`** (2 hits) — `* New user logon`; `NEWLET.ASC`
- `rgy2k:RENEGADE__rgy2ksrc/newusers.pas:L47-122` **`doitall`** (3 hits) — `newinfo.mnu`; `FIRSTCMD`
- `tg25:NEWUSERS.PAS:L124-220` **`p2`** (3 hits) — `newuser.inf`; `newuser`
- `imp71:IMPULSE__imp71src/NEWUSERS.PAS:L55-171` **`p2`** (2 hits) — `newuser.inf`; `newuser`

### `OVL03` (overlay, 14,038 B) → suggested `COMMON2`
- `rgy2k:RENEGADE__rgy2ksrc/common2.pas:L529-828` **`skey1`** (25 hits) — `Auto chat buffering - [O]ff [S]epara`; `Activity trapping - [O]ff [S]eperate`
- `rgy2k:RENEGADE__rgy2ksrc/common2.pas:L961-1011` **`shd`** (6 hits) — `Restrictions & special ("!" to clear`; `Access flags ("!" to toggle all)`
- `tg25:COMMON2.PAS:L59-327` **`skey1`** (6 hits) — `Log options - [T]rap activity [C]hat`; `Temporary SysOp access granted.`
- `imp71:IMPULSE__imp71src/COMMON2.PAS:L151-406` **`sysopKeys`** (6 hits) — `Log options - [T]rap activity [C]hat`; `Temporary SysOp access granted.`
- `rgy2k:RENEGADE__rgy2ksrc/common2.pas:L866-933` **`tleft`** (4 hits) — `^7You have used up all of your time.`; `Logged user off for system event`
- `rgy2k:RENEGADE__rgy2ksrc/common2.pas:L219-462` **`status_screen`** (4 hits) — `FullScrn`; `Regular`

### `OVL04` (overlay, 4,660 B) → suggested `SYSCHAT`
- `rgy2k:RENEGADE__rgy2ksrc/syschat.pas:L147-265` **`chat`** (11 hits) — `^5/TYPE d:\path\filename.ext^3: Type`; `^5/PAGE^3:  Page the SysOp and User`
- `tg25:COMMON1.PAS:L518-644` **`chat`** (11 hits) — `^5/TYPE d:\path\filename.ext^3: Type`; `^5/PAGE^3:  Page the SysOp and User`
- `rgy2k:RENEGADE__rgy2ksrc/syschat.pas:L114-146` **`chatfile`** (5 hits) — `Cannot open chat log file:`; `Recorded with user:`
- `rgy2k:RENEGADE__rgy2ksrc/syschat.pas:L20-113` **`reqchat`** (8 hits) — `Tried chatting (more than`; `^4Chat attempt:`
- `tg25:MISC1.PAS:L27-111` **`reqchat`** (4 hits) — `Tried chatting (more than`; `nosysop`
- `imp71:IMPULSE__imp71src/MISC1.PAS:L35-64` **`reqchat`** (3 hits) — `Tried chatting (more than`; `times!)`

### `OVL05` (overlay, 15,708 B) → suggested `EMAIL`
- `rgy2k:RENEGADE__rgy2ksrc/email.pas:L514-852` **`rescan`** (24 hits) — `Delete original message?`; `Zap (delete w/o receipt)`
- `rgy2k:RENEGADE__rgy2ksrc/email.pas:L120-284` **`doit`** (16 hits) — `Begin entering user names, numbers, `; `Your access privledges do not includ`
- `rgy2k:RENEGADE__rgy2ksrc/email.pas:L853-941` **`mailr`** (14 hits) — `Goto which message? (1-`; `* Undeleted mail from`
- `tg25:MAIL6.PAS:L86-153` **`mailr`** (12 hits) — `Goto which message? (1-`; `Mail read (?=help) :`
- `imp71:IMPULSE__imp71src/MAIL6.PAS:L86-153` **`mailr`** (12 hits) — `Goto which message? (1-`; `Mail read (?=help) :`
- `rgy2k:RENEGADE__rgy2ksrc/email.pas:L942-1030` **`showemail`** (12 hits) — `Outgoing mail (?=help) :`; `^3No outgoing messages.`

### `OVL06` (overlay, 10,124 B) → suggested `MAIL0`
- `rgy2k:RENEGADE__rgy2ksrc/mail0.pas:L383-526` **`headerline`** (21 hits) — `^1 Replies: ^5`; `^1 Refer #: ^5`
- `rgy2k:RENEGADE__rgy2ksrc/mail0.pas:L315-382` **`extract`** (4 hits) — `Strip color codes from output?`; `Cannot create file.`
- `rgy2k:RENEGADE__rgy2ksrc/rg_mkm.pas:L583-658` **`MsgObj`** (4 hits) — `Strip color codes from output?`; `Cannot create file.`
- `rgy2k:RENEGADE__rgy2ksrc/mail0.pas:L527-665` **`readmsg`** (4 hits) — `Download now?`; `Move file(s)?`
- `rgy2k:RENEGADE__rgy2ksrc/rg_mkm.pas:L659-796` **`readmsg`** (4 hits) — `Download now?`; `Move file(s)?`
- `tg25:MAIL4.PAS:L97-470` **`getout`** (2 hits) — `Strip color codes from output?`; `Are you sure?`

### `OVL07` (overlay, 5,789 B) → suggested `FILE8`
- `rgy2k:RENEGADE__rgy2ksrc/file8.pas:L179-346` **`send`** (19 hits) — `Assuming you download the files alre`; `you would exceed the maximum downloa`
- `tg25:FILE8.PAS:L135-264` **`send1`** (7 hits) — `Assuming you download the files alre`; `your upload/download ratio would be `
- `rgy2k:RENEGADE__rgy2ksrc/file8.pas:L106-170` **`batchadd`** (2 hits) — `Insufficient time for transfer.`; `The batch queue is full.`
- `rgy2k:RENEGADE__rgy2ksrc/file6.pas:L304-587` **`editbatch`** (2 hits) — `Autologoff after file transfer?`; `Invalid entry.`
- `rgy2k:RENEGADE__rgy2ksrc/file8.pas:L347-421` **`receive`** (2 hits) — `Ready to receive`; `Invalid entry.`

### `OVL08` (overlay, 18,571 B) → suggested `MULTNODE`
- `rgy2k:RENEGADE__rgy2ksrc/multnode.pas:L443-1078` **`set_color`** (20 hits) — `^0The following people are in global`; `^9Your message interruption is now`
- `rgy2k:RENEGADE__rgy2ksrc/multnode.pas:L241-285` **`AddToRoom`** (8 hits) — `^1You are now in conference room ^3`; `^1You are the only one present.`
- `rgy2k:RENEGADE__rgy2ksrc/multnode.pas:L1211-1242` **`list_nodes`** (8 hits) — `Using offline mail`; `Transferring files`
- `rgy2k:RENEGADE__rgy2ksrc/tem.pas:L75-105` **`list_nodes`** (8 hits) — `Using offline mail`; `Transferring files`
- `rgy2k:RENEGADE__rgy2ksrc/multnode.pas:L382-430` **`showroom`** (8 hits) — `This room is in anonymous mode.`; `^9Conference Room: ^3`
- `rgy2k:RENEGADE__rgy2ksrc/multnode.pas:L1079-1096` **`toggle_chat_avail`** (2 hits) — `You are now available for chat.`; `You are not available for chat.`

### `OVL09` (overlay, 14,359 B) → suggested `OFFLINE`
- `rgy2k:RENEGADE__rgy2ksrc/offline.pas:L129-611` **`updatepointers`** (24 hits) — `Maximum number of messages per QWK p`; `Maximum number of messages per base `
- `rgy2k:RENEGADE__rgy2ksrc/offline.pas:L626-981` **`findbase`** (6 hits) — `Unable to decompress REP packet.`; `Send this with your real name?`
- `rgy2k:RENEGADE__rgy2ksrc/offline.pas:L41-72` **`messagepointers`** (2 hits) — `Reset last read pointers.`; `Illegal date.`
- `rgy2k:RENEGADE__rgy2ksrc/mail1.pas:L1584-1790` **`saveit`** (2 hits) — `Send this with your real name?`; `* Origin:`
- `inq26:INIQUITY__inq26src/src/go/QWKMAIL.PAS:L180-483` **`qdUpdatePtrs`** (2 hits) — `MESSAGES.DAT`; `CONTROL.DAT`

### `OVL11` (overlay, 2,230 B) → suggested `TIMEBANK`
- `rgy2k:RENEGADE__rgy2ksrc/timebank.pas:L16-60` **`deposit`** (11 hits) — `minutes to your account per day!`; `^7Your account deposit limit is`
- `rgy2k:RENEGADE__rgy2ksrc/timebank.pas:L61-104` **`withdraw`** (7 hits) — `^7You cannot withdraw any more time `; `^5Withdrawn today : ^3`
- `tg25:MISC1.PAS:L118-208` **`cantdeposit`** (5 hits) — `minutes to your account per day!`; `TimeBank: Deposited`
- `imp71:IMPULSE__imp71src/TIMEBANK.PAS:L76-167` **`cantdeposit`** (5 hits) — `minutes to your account per day!`; `TimeBank: Deposited`

### `OVL12` (overlay, 12,846 B) → suggested `ARCHIVE2`
- `rgy2k:RENEGADE__rgy2ksrc/archive2.pas:L171-669` **`cvtfiles`** (38 hits) — `^5NOTE: File already exists in listi`; `Archive type to use? (?=List) :`
- `tg25:ARCHIVE2.PAS:L171-680` **`cvtfiles`** (32 hits) — `Archive type to use? (?=List) :`; `Archive format not supported.`
- `rgy2k:RENEGADE__rgy2ksrc/archive3.pas:L132-180` **`rezipstuff`** (10 hits) — `Total archives converted :`; `Space wasted             :`
- `tg25:ARCHIVE3.PAS:L135-192` **`rezipstuff`** (10 hits) — `Total archives converted :`; `Space wasted             :`
- `rgy2k:RENEGADE__rgy2ksrc/archive3.pas:L17-131` **`cvtfiles`** (9 hits) — `Space wasted             :`; `New total space taken up :`
- `tg25:ARCHIVE3.PAS:L19-134` **`cvtfiles`** (7 hits) — `Space wasted             :`; `New total space taken up :`

### `OVL13` (overlay, 4,058 B) → suggested `ARCHIVE3`
- `rgy2k:RENEGADE__rgy2ksrc/archive3.pas:L132-180` **`rezipstuff`** (13 hits) — `Conversion process complete at`; `(such as REZIP.EXE) ? (Y/N) :`
- `rgy2k:RENEGADE__rgy2ksrc/archive2.pas:L171-669` **`cvtfiles`** (15 hits) — `Total archives converted :`; `Space wasted             :`
- `tg25:ARCHIVE2.PAS:L171-680` **`cvtfiles`** (13 hits) — `Total archives converted :`; `Space wasted             :`
- `tg25:ARCHIVE3.PAS:L135-192` **`rezipstuff`** (11 hits) — `(such as REZIP.EXE) ? (Y/N) :`; `Total archives converted :`
- `rgy2k:RENEGADE__rgy2ksrc/archive3.pas:L17-131` **`cvtfiles`** (10 hits) — `Space wasted             :`; `New total space taken up :`
- `tg25:ARCHIVE3.PAS:L19-134` **`cvtfiles`** (7 hits) — `Space wasted             :`; `New total space taken up :`

### `OVL14` (overlay, 1,151 B) → suggested `FILE13`
- `rgy2k:RENEGADE__rgy2ksrc/file13.pas:L64-107` **`sort`** (2 hits) — `Sort all directories?`; `Sorted file areas`

### `OVL15` (overlay, 10,778 B) → suggested `FILE5`
- `rgy2k:RENEGADE__rgy2ksrc/file5.pas:L59-451` **`docmd`** (25 hits) — `Wildcards not allowed in destination`; `Unable to create directory.`
- `inq26:INIQUITY__inq26src/src/go/MICRODOS.PAS:L128-554` **`mdMicroCommand`** (18 hits) — `Wildcards not allowed in destination`; `Unable to create directory.`
- `tg25:FILE5.PAS:L62-492` **`restr1`** (17 hits) — `Wildcards not allowed in destination`; `Unable to create directory.`
- `imp71:IMPULSE__imp71src/IMPDOS.PAS:L56-341` **`restr1`** (12 hits) — `Wildcards not allowed in destination`; `Unable to create directory.`
- `rgy2k:RENEGADE__rgy2ksrc/file5.pas:L458-607` **`uploadfiles`** (4 hits) — `Upload (Yes, No, All, Quit)?`; `Search all directories?`
- `tg25:ARCHIVE2.PAS:L171-680` **`cvtfiles`** (2 hits) — `Search all directories?`; `FILENAME.`

### `OVL16` (overlay, 709 B) → suggested `MENUS4`
- `rgy2k:RENEGADE__rgy2ksrc/menus4.pas:L15-48` **`autovalidationcmd`** (5 hits) — `This user has auto-validated himself`; `Used auto-validation password.`
- `tg25:MENUS4.PAS:L22-63` **`autovalidationcmd`** (2 hits) — `Password:`; `autoval`

### `OVL17` (overlay, 12,996 B) → suggested `MAIL5`
- `rgy2k:RENEGADE__rgy2ksrc/mail5.pas:L183-565` **`CantBeSeen`** (27 hits) — `Edit name (P)osted to, (R)eal name, `; `Is this to be a private reply?`
- `rgy2k:RENEGADE__rgy2ksrc/mail5.pas:L29-99` **`nope`** (6 hits) — `Your access does not allow you to po`; `Insufficient account balance to post`
- `rgy2k:RENEGADE__rgy2ksrc/mail5.pas:L652-821` **`searchboard`** (8 hits) — `Scan new messages only?`; `Text to scan for :`
- `tg25:MAIL5.PAS:L317-642` **`scaninput`** (2 hits) — `Is this to be a private reply?`; `Validate messages here?`

### `OVL18` (overlay, 3,769 B) → suggested `MAIL6`
- `rgy2k:RENEGADE__rgy2ksrc/mail6.pas:L180-205` **`doshowpackbases`** (3 hits) — `Packed all message bases`; `^1Packing ^5Private Mail`
- `rgy2k:RENEGADE__rgy2ksrc/mail6.pas:L206-218` **`packmessagebases`** (3 hits) — `Pack all message bases?`; `Packed message base ^5`

### `OVL20` (overlay, 2,323 B) → suggested `SYSOP11`
- `rgy2k:RENEGADE__rgy2ksrc/sysop11.pas:L19-41` **`chuser`** (2 hits) — `---> ^7Switched accounts to: ^5`; `Change to which user?`
- `tg25:SYSOP11.PAS:L106-129` **`showlogs`** (3 hits) — `Date (MM/DD/YY) or # days ago (0-`; `sysop.log`
- `imp71:IMPULSE__imp71src/SYSOP11.PAS:L100-132` **`showlogs`** (2 hits) — `Date (MM/DD/YY) or # days ago (0-`; `days ago.`
- `rgy2k:RENEGADE__rgy2ksrc/sysop11.pas:L96-123` **`showlogs`** (3 hits) — `Viewed SysOp Log -`; `sysop.log`
- `rgy2k:RENEGADE__rgy2ksrc/sysop11.pas:L48-95` **`mrnn`** (2 hits) — `HISTORY.DAT not found.`; `history.dat`
- `rgy2k:RENEGADE__rgy2ksrc/maint.pas:L454-622` **`DailyMaint`** (2 hits) — `history.dat`; `sysop.log`

### `OVL21` (overlay, 8,369 B) → suggested `SYSOP10`
- `rgy2k:RENEGADE__rgy2ksrc/sysop10.pas:L115-296` **`edittopics`** (40 hits) — `Voting topic editor (?=help) :`; `Voting topic to delete? (1-`
- `rgy2k:RENEGADE__rgy2ksrc/sysop10.pas:L33-114` **`editchoices`** (21 hits) — `^1<CR>Redisplay screen`; `New number of voters:`
- `rgy2k:RENEGADE__rgy2ksrc/sysop10.pas:L297-366` **`confeditor`** (9 hits) — `Modify which conference (@,A-Z)?`; `Insert which conference (A-Z)?`
- `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas:L348-677` **`bem`** (10 hits) — `Begin editing at which? (1-`; `First entry in list`
- `rgy2k:RENEGADE__rgy2ksrc/sysop8.pas:L188-505` **`bem`** (10 hits) — `Begin editing at which? (1-`; `First entry in list`
- `rgy2k:RENEGADE__rgy2ksrc/sysop9.pas:L152-375` **`dlbem`** (10 hits) — `Begin editing at which? (1-`; `First entry in list`

### `OVL22` (overlay, 9,962 B) → suggested `SYSOP9`
- `rgy2k:RENEGADE__rgy2ksrc/sysop9.pas:L152-375` **`dlbem`** (47 hits) — `(^3D^1)ate uploaded  du(^3P^1)e chec`; `Move old DIR file to new directory?`
- `tg25:SYSOP9.PAS:L197-435` **`dlbem`** (26 hits) — `Move old DIR file to new directory?`; `New archive type ("0" for none) [`
- `imp71:IMPULSE__imp71src/SYSOP9.PAS:L191-407` **`dlbem`** (24 hits) — `Move old DIR file to new directory?`; `- Insuffient space on drive`
- `rgy2k:RENEGADE__rgy2ksrc/sysop9.pas:L396-501` **`atyp`** (13 hits) — `File base to insert before? (1-`; `File base to delete? (1-`
- `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas:L348-677` **`bem`** (16 hits) — `Begin editing at which? (1-`; `^12. Filename    : ^5`
- `rgy2k:RENEGADE__rgy2ksrc/sysop8.pas:L188-505` **`bem`** (16 hits) — `Begin editing at which? (1-`; `^12. Filename    : ^5`

### `OVL23` (overlay, 14,409 B) → suggested `RG_MCFG`
- `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas:L348-677` **`bem`** (70 hits) — `[L]ocal [E]choMail [G]roupMail [Q]wk`; `#:Modify item   <CR>Redisplay screen`
- `rgy2k:RENEGADE__rgy2ksrc/sysop8.pas:L188-505` **`bem`** (70 hits) — `[L]ocal [E]choMail [G]roupMail [Q]wk`; `#:Modify item   <CR>Redisplay screen`
- `tg25:SYSOP8.PAS:L285-598` **`bem`** (42 hits) — `#:Modify item   <CR>Redisplay screen`; `Create message directory now?`
- `imp71:IMPULSE__imp71src/SYSOP8.PAS:L277-601` **`bem`** (37 hits) — `#:Modify item   <CR>Redisplay screen`; `Create message directory now?`
- `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas:L16-172` **`flagstate`** (15 hits) — `Board number to insert before? (1-`; `Board number to delete? (1-`
- `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas:L693-816` **`anont`** (15 hits) — `Board number to insert before? (1-`; `Board number to delete? (1-`

### `OVL24` (overlay, 10,607 B) → suggested `SYSOP7`
- `rgy2k:RENEGADE__rgy2ksrc/sysop7.pas:L203-518` **`sfl`** (54 hits) — `Insert before which command? (1-`; `Copy before which command? (1-`
- `tg25:SYSOP7.PAS:L262-522` **`sfl`** (31 hits) — `Insert before which command? (1-`; `Insert how many commands? (1-`
- `imp71:IMPULSE__imp71src/SYSOP7.PAS:L214-474` **`sfl`** (21 hits) — `Insert before which command? (1-`; `Insert how many commands? (1-`
- `tg25:SYSOP11.PAS:L134-195` **`sfl`** (10 hits) — `7. Forced ?-level:`; `8. Generic info  :`
- `imp71:IMPULSE__imp71src/SYSOP11.PAS:L137-193` **`sfl`** (8 hits) — `7. Forced ?-level:`; `8. Generic info  :`
- `rgy2k:RENEGADE__rgy2ksrc/sysop7.pas:L28-62` **`makenewfile`** (4 hits) — `(Q)uit back to the main menu`; `New Renegade Menu`

### `OVL25` (overlay, 2,150 B) → suggested `SYSOP7M`
- `rgy2k:RENEGADE__rgy2ksrc/sysop7m.pas:L17-112` **`memm`** (20 hits) — `Begin editing at which? (1-`; `New short description:`
- `tg25:SYSOP7M.PAS:L24-123` **`memm`** (13 hits) — `Begin editing at which? (1-`; `New short description:`
- `imp71:IMPULSE__imp71src/SYSOP7M.PAS:L25-163` **`memm`** (8 hits) — `Begin editing at which? (1-`; `New short description:`
- `tg25:SYSOP8.PAS:L285-598` **`bem`** (4 hits) — `Begin editing at which? (1-`; `Jump to entry:`
- `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas:L348-677` **`bem`** (3 hits) — `Begin editing at which? (1-`; `Jump to entry:`
- `rgy2k:RENEGADE__rgy2ksrc/sysop5.pas:L228-519` **`gfepi`** (3 hits) — `Begin editing at which? (1-`; `Jump to entry:`

### `OVL26` (overlay, 7,709 B) → suggested `SYSOP6`
- `rgy2k:RENEGADE__rgy2ksrc/sysop6.pas:L99-250` **`eem`** (32 hits) — `Would you like this event to disconn`; `Run this event later if the event ti`
- `rgy2k:RENEGADE__rgy2ksrc/sysop6.pas:L251-329` **`eep`** (13 hits) — `You already have the maximum number `; `Move before which event? (1-`
- `tg25:SYSOP6.PAS:L230-303` **`eep`** (11 hits) — `Move before which event? (1-`; `Event to insert before? (1-`
- `imp71:IMPULSE__imp71src/SYSOP6.PAS:L230-303` **`eep`** (11 hits) — `Move before which event? (1-`; `Event to insert before? (1-`
- `tg25:SYSOP6.PAS:L101-229` **`eem`** (11 hits) — `New busy time (0 for none) :`; `Begin editing at which? (1-`
- `imp71:IMPULSE__imp71src/SYSOP6.PAS:L101-229` **`eem`** (11 hits) — `New busy time (0 for none) :`; `Begin editing at which? (1-`

### `OVL27` (overlay, 1,895 B) → suggested `SYSOP2`
- `imp71:IMPULSE__imp71src/SYSOP2.PAS:L28-132` **`DrawFirst`** (4 hits) — `UL/DL # files ratio (# files can DL `; `UL/DL K-bytes ratio (#k can DL per 1`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2.pas:L27-90` **`changestuff`** (2 hits) — `2. Max calls per day`; `1. Time allowed per`

### `OVL28` (overlay, 9,094 B) → suggested `MAINT`
- `rgy2k:RENEGADE__rgy2ksrc/maint.pas:L454-622` **`DailyMaint`** (18 hits) — `>> Renegade SysOp Log for`; `Updating data files ...`
- `rgy2k:RENEGADE__rgy2ksrc/maint.pas:L53-321` **`onlinetime`** (19 hits) — `System will be shut down in`; `Cleaning up work areas...`
- `rgy2k:RENEGADE__rgy2ksrc/maint.pas:L322-453` **`LogoffMaint`** (5 hits) — `^4 / Time on: ^3`; `^7-= Hung Up =-`
- `tg25:LOGON2.PAS:L103-377` **`onlinetime`** (4 hits) — `Happy Birthday,`; `laston.dat`
- `tg25:COMMON.PAS:L1834-1875` **`doeventstuff`** (2 hits) — `System will be shut down in`; `revent`
- `rgy2k:RENEGADE__rgy2ksrc/boot.pas:L77-456` **`findbadpaths`** (3 hits) — `NO CARRIER`; `sysop.log`

### `OVL29` (overlay, 1,952 B) → suggested `AUTOMSG`
- `rgy2k:RENEGADE__rgy2ksrc/automsg.pas:L70-109` **`wamsg`** (5 hits) — `You are restricted from writing auto`; `Post Anonymously?`
- `rgy2k:RENEGADE__rgy2ksrc/automsg.pas:L17-69` **`readamsg`** (4 hits) — `^0No AutoMessage available.`; `(Posted Anonymously)`
- `tg25:MAIL9.PAS:L206-275` **`wamsg`** (2 hits) — `You are restricted from writing auto`; `Post Anonymously?`
- `rgy2k:RENEGADE__rgy2ksrc/automsg.pas:L110-131` **`replyamsg`** (3 hits) — `Nothing to reply to.`; `Your auto-message`
- `tg25:MAIL9.PAS:L276-294` **`replyamsg`** (2 hits) — `Nothing to reply to.`; `Your auto-message`
- `imp71:IMPULSE__imp71src/MAIL9.PAS:L192-210` **`replyAutoMsg`** (2 hits) — `Nothing to reply to.`; `Your auto-message`

### `OVL30` (overlay, 5,554 B) → suggested `VOTE`
- `rgy2k:RENEGADE__rgy2ksrc/vote.pas:L317-383` **`addtopic`** (6 hits) — `Allow other users to add choices?`; `No room for additional topics!`
- `rgy2k:RENEGADE__rgy2ksrc/vote.pas:L206-294` **`govote`** (6 hits) — `Change your vote?`; `Add this choice?`
- `rgy2k:RENEGADE__rgy2ksrc/vote.pas:L188-205` **`results`** (2 hits) — `Results of which topic (1-`; `,?=List) :`

### `OVL31` (overlay, 992 B) → suggested `SYSOP2M`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2m.pas:L15-74` **`pocreditconfig`** (5 hits) — `^1A. Charge/minute       :^5`; `^1C. Email sent          :^5`

### `OVL32` (overlay, 4,453 B) → suggested `SYSOP2L`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2l.pas:L35-195` **`poarcconfig`** (21 hits) — `^5Archive configuration edit`; `1-3:Archive comments files`
- `tg25:SYSOP2FA.PAS:L41-203` **`poarcconfig`** (16 hits) — `Begin editing at which?`; `Insert before which (1-`
- `rgy2k:RENEGADE__rgy2ksrc/sysop5.pas:L228-519` **`gfepi`** (4 hits) — `Insert before which (1-`; `<CR>Redisplay screen`
- `tg25:SYSOP5.PAS:L250-542` **`gfepi`** (4 hits) — `Insert before which (1-`; `<CR>Redisplay screen`
- `rgy2k:RENEGADE__rgy2ksrc/sysop9.pas:L152-375` **`dlbem`** (3 hits) — `<CR>Redisplay screen`; `Quit and save`
- `tg25:SYSOP7.PAS:L262-522` **`sfl`** (3 hits) — `<CR>Redisplay screen`; `Quit and save`

### `OVL33` (overlay, 834 B) → suggested `SYSOP21`
- `rgy2k:RENEGADE__rgy2ksrc/sysop21.pas:L22-73` **`showsecrange`** (3 hits) — `Value to set (0-32767):`; `To   (0-255):`
- `tg25:SYSOP21.PAS:L29-83` **`showsecrange`** (2 hits) — `Value to set (0-32767):`; `To   (0-255):`
- `imp71:IMPULSE__imp71src/SYSOP21.PAS:L21-75` **`showsecrange`** (2 hits) — `Value to set (0-32767):`; `To   (0-255):`

### `OVL34` (overlay, 7,081 B) → suggested `SYSOP2J`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2j.pas:L29-124` **`showstrings`** (50 hits) — `^1I. Quote header L#2 :`; `^1E. New User Password:`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2j.pas:L125-236` **`dostringstuff`** (7 hits) — `^1Enter new auto message border char`; `^5String configuration - page`
- `imp71:IMPULSE__imp71src/SYSOP2S.PAS:L91-303` **`showstrings`** (5 hits) — `File NewScan line`; `Download line`
- `tg25:SYSOP2S.PAS:L118-215` **`dostringstuff`** (2 hits) — `Enter new echo character:`; `string.dat`
- `imp71:IMPULSE__imp71src/SYSOP2S.PAS:L304-527` **`dostringstuff`** (2 hits) — `Enter new echo character:`; `string.dat`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2j.pas:L15-21` **`instring`** (2 hits) — `Enter new "`; `" string:`

### `OVL35` (overlay, 1,412 B) → suggested `SYSOP2I`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2i.pas:L15-83` **`poqwk`** (16 hits) — `Maximum total messages in a QWK pack`; `Maximum messages per base in a packe`

### `OVL36` (overlay, 3,263 B) → suggested `SYSOP2H`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2h.pas:L26-135` **`pofido`** (11 hits) — `Attributes [PCKIHL] [?]Help [Q]uit :`; `^1J. UUCP gate address       : ^5`
- `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas:L348-677` **`bem`** (5 hits) — `Enter new origin line`; `standard text`
- `rgy2k:RENEGADE__rgy2ksrc/sysop8.pas:L188-505` **`bem`** (5 hits) — `Enter new origin line`; `standard text`
- `tg25:SYSOP8.PAS:L285-598` **`bem`** (5 hits) — `Enter new origin line`; `standard text`
- `imp71:IMPULSE__imp71src/SYSOP8.PAS:L277-601` **`bem`** (5 hits) — `Enter new origin line`; `standard text`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2h.pas:L17-25` **`incolor`** (2 hits) — `color (0-9) :`; `Enter new`

### `OVL37` (overlay, 7,573 B) → suggested `NODELIST`
- `rgy2k:RENEGADE__rgy2ksrc/nodelist.pas:L413-570` **`Pull`** (15 hits) — `You do not have enough credit to net`; `That name is not in the nodelist!`
- `rgy2k:RENEGADE__rgy2ksrc/nodelist.pas:L571-634` **`ChangeFlags`** (9 hits) — `Change default netmail flags?`; `^4Current flags: ^5`
- `rgy2k:RENEGADE__rgy2ksrc/nodelist.pas:L98-113` **`netmail_attr`** (6 hits) — `Update Request`; `File Request`

### `OVL38` (overlay, 4,564 B) → suggested `SYSOP2G`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2g.pas:L67-196` **`autoacch`** (27 hits) — `#:Modify item   <CR>Redisplay screen`; `Toggle AR Flag? (A-Z) <CR>=Quit [`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2g.pas:L197-234` **`ponewauto`** (3 hits) — `Begin editing at which? (A-Z) :`; `Subscription editor (?=help) :`
- `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas:L348-677` **`bem`** (5 hits) — `#:Modify item   <CR>Redisplay screen`; `Jump to entry:`
- `rgy2k:RENEGADE__rgy2ksrc/sysop8.pas:L188-505` **`bem`** (5 hits) — `#:Modify item   <CR>Redisplay screen`; `Jump to entry:`
- `tg25:SYSOP8.PAS:L285-598` **`bem`** (5 hits) — `#:Modify item   <CR>Redisplay screen`; `Jump to entry:`
- `imp71:IMPULSE__imp71src/SYSOP8.PAS:L277-601` **`bem`** (5 hits) — `#:Modify item   <CR>Redisplay screen`; `Jump to entry:`

### `OVL39` (overlay, 2,266 B) → suggested `SYSOP2F`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2f.pas:L15-88` **`pofilesconfig`** (11 hits) — `^1K. Upload time refund percent     `; `^1O. Min k-bytes to save for resume `
- `imp71:IMPULSE__imp71src/SYSOP2F.PAS:L15-116` **`pofilesconfig`** (5 hits) — `New min resume k-bytes:`; `)  (255 to disable)`
- `tg25:SYSOP2F.PAS:L22-91` **`pofilesconfig`** (5 hits) — `New min resume k-bytes:`; `)  (255 to disable)`

### `OVL40` (overlay, 3,886 B) → suggested `SYSOP2E`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2e.pas:L24-152` **`poflagfunc`** (21 hits) — `^1  S. Use IEMSI handshakes      :^5`; `^1  U. Swap shell function       :^5`
- `tg25:SYSOP2E.PAS:L30-168` **`poflagfunc`** (7 hits) — `[E]nable [D]isable this function:`; `De-compressing bases...`
- `imp71:IMPULSE__imp71src/SYSOP2E.PAS:L15-135` **`poflagfunc`** (5 hits) — `[E]nable [D]isable this function:`; `De-compressing bases...`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2e.pas:L15-23` **`sltype`** (3 hits) — `Printer & File`; `Printer only`
- `tg25:SYSOP2E.PAS:L21-29` **`sltype`** (3 hits) — `Printer & File`; `Printer only`

### `OVL41` (overlay, 4,257 B) → suggested `SYSOP2D`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2d.pas:L36-189` **`mmacroo`** (19 hits) — `^1  S. Number of system callers  :^5`; `^1  P. Blank WFC menu minutes    :^5`
- `tg25:MISC3.PAS:L60-142` **`mmacroo`** (4 hits) — `Is this what you want?`; `Macro not saved.`
- `tg25:SYSOP2D.PAS:L22-105` **`pogenvar`** (2 hits) — `New value:`; `(0-255)`

### `OVL42` (overlay, 2,278 B) → suggested `SYSOP2C`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2c.pas:L16-81` **`poslsettings`** (23 hits) — `^1H. Send e-mail      :^5`; `^1J. See anon E-mail  :^5`

### `OVL43` (overlay, 6,067 B) → suggested `SYSOP2B`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2b.pas:L57-260` **`WhichBaud`** (59 hits) — `^1    E. CALLER ID      : ^5`; `^1    A. NO CARRIER     : ^5`
- `rgy2k:RENEGADE__rgy2ksrc/boot.pas:L77-456` **`findbadpaths`** (19 hits) — `CONNECT 115200`; `CONNECT 14400`
- `imp71:IMPULSE__imp71src/WFCMENU.PAS:L89-147` **`getresultcode`** (17 hits) — `CONNECT 115200`; `CONNECT 14400`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2b.pas:L30-48` **`newmodemstring`** (6 hits) — `Use: "|" for a carriage return`; `"~" for a half-second delay`
- `tg25:SYSOP2A.PAS:L54-81` **`newmodemstring`** (3 hits) — `"~" for a half-second delay`; `string: "`
- `imp71:IMPULSE__imp71src/SYSOP2A.PAS:L47-71` **`newmodemstring`** (3 hits) — `"~" for a half-second delay`; `string: "`

### `OVL44` (overlay, 15,614 B) → suggested `SYSOP2K`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2k.pas:L430-629` **`emailcolors`** (36 hits) — `Scheme number to insert before? (1-`; `Board number to delete? (1-`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2k.pas:L210-270` **`filecolors`** (21 hits) — `Latest version of Renegade!`; `Latest Renegade upgrade.`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2k.pas:L384-429` **`qwkcolors`** (20 hits) — `C Base name field`; `Color to change :`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2k.pas:L271-321` **`msgcolors`** (14 hits) — `Color to change :`; `Is this correct?`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2k.pas:L322-352` **`fileareacolors`** (8 hits) — `Color to change :`; `C Base Name Field`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2k.pas:L353-383` **`msgareacolors`** (8 hits) — `Color to change :`; `C Base Name Field`

### `OVL45` (overlay, 5,231 B) → suggested `BULLETIN`
- `tg25:MISC2.PAS:L92-169` **`abbs`** (3 hits) — `Do you want to add to the BBS list?`; `Added to BBS list:`
- `rgy2k:RENEGADE__rgy2ksrc/bbslist.pas:L107-279` **`AddEditBBSList`** (2 hits) — `^7You are restricted from adding to `; `Added to BBS list:`
- `rgy2k:RENEGADE__rgy2ksrc/bulletin.pas:L24-56` **`bulletins`** (3 hits) — `ABCDEFGHIJKLMNOPQRSTUVWXYZ?`; `bulletin;bullet`
- `tg25:MISC2.PAS:L60-91` **`bulletins`** (2 hits) — `bulletin;bullet`; `bulletin;`

### `OVL47` (overlay, 24,229 B) → suggested `MAIL1`
- `rgy2k:RENEGADE__rgy2ksrc/mail1.pas:L1279-1583` **`uploadfile`** (35 hits) — `Enter file to import [Enter=Upload]:`; `^3Message editor (^0?^3=^0help^3) :`
- `tg25:MAIL1.PAS:L357-576` **`inputthemessage`** (15 hits) — `^3Command (^0?^3=^0help^3) : ^3`; `Insert before which line (1-`
- `rgy2k:RENEGADE__rgy2ksrc/mail1.pas:L133-182` **`fileattach`** (5 hits) — `You cannot use that file name.`; `Attach a file to this message?`
- `rgy2k:RENEGADE__rgy2ksrc/mail1.pas:L1225-1267` **`Replace`** (5 hits) — `^4Enter replacement string:`; `^7Invalid line number.`
- `rgy2k:RENEGADE__rgy2ksrc/mail1.pas:L28-113` **`anonymous`** (6 hits) — `2. Problemed Person`; `Post anonymously?`
- `rgy2k:RENEGADE__rgy2ksrc/mail1.pas:L819-848` **`prepare_screen`** (4 hits) — `^1(Ctrl-Z = Help)  ^5To:^1`; `remaining online!`

### `OVL48` (overlay, 5,511 B) → suggested `SYSOP2A`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2a.pas:L60-203` **`pofile`** (33 hits) — `Do you want local security to remain`; `New minimum baud rate override passw`
- `tg25:SYSOP2B.PAS:L74-241` **`pofile`** (12 hits) — `New pre-event warning time [`; `B. New user password     :`
- `imp71:IMPULSE__imp71src/SYSOP2B.PAS:L70-222` **`pofile`** (9 hits) — `New pre-event warning time [`; `B. New user password     :`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2a.pas:L34-59` **`gettimerange`** (4 hits) — `Starting time:`; `Undeclared`
- `tg25:SYSOP2B.PAS:L45-73` **`gettimerange`** (4 hits) — `Starting time:`; `Undeclared`
- `imp71:IMPULSE__imp71src/SYSOP2B.PAS:L36-69` **`gettimerange`** (4 hits) — `Starting time:`; `Undeclared`

### `OVL49` (overlay, 8,777 B) → suggested `SYSOP1`
- `rgy2k:RENEGADE__rgy2ksrc/sysop1.pas:L95-307` **`nnon`** (45 hits) — `Type: (C)ommand (E)xternal (O)ff :`; `New "Filename" log position? [`
- `tg25:SYSOP1.PAS:L145-377` **`pprint`** (34 hits) — `New "Filename" log position? [`; `New "Status" log position? [`
- `imp71:IMPULSE__imp71src/SYSOP1.PAS:L131-363` **`pprint`** (34 hits) — `New "Filename" log position? [`; `New "Status" log position? [`
- `rgy2k:RENEGADE__rgy2ksrc/sysop1.pas:L326-388` **`nar`** (9 hits) — `Protocol to insert before? (0-`; `Protocol to delete? (0-`
- `tg25:SYSOP1.PAS:L395-456` **`nar`** (9 hits) — `Protocol to insert before? (0-`; `Protocol to delete? (0-`
- `imp71:IMPULSE__imp71src/SYSOP1.PAS:L381-441` **`nar`** (9 hits) — `Protocol to insert before? (0-`; `Protocol to delete? (0-`

### `OVL50` (overlay, 18,746 B) → suggested `FILE1`
- `rgy2k:RENEGADE__rgy2ksrc/file1.pas:L726-1050` **`ul`** (35 hits) — `^8--->^3 Upload failure: Main BBS dr`; `^7[Q]uit or Upload this? (Y/N) [`
- `tg25:FILE1.PAS:L562-858` **`ul`** (20 hits) — `Unable to upload that filename.`; `Save file for a later resume?`
- `rgy2k:RENEGADE__rgy2ksrc/file1.pas:L614-725` **`searchb`** (12 hits) — `^5Searching for possible duplicates `; `User entered upload filename "`
- `rgy2k:RENEGADE__rgy2ksrc/file1.pas:L123-233` **`dlx`** (12 hits) — `1 file successfully sent in`; `Download unsuccessful.`
- `rgy2k:RENEGADE__rgy2ksrc/file12.pas:L132-535` **`UpFile`** (8 hits) — `^8--->^3 Upload failure: Main BBS dr`; `Save file for a later resume?`
- `tg25:FILE1.PAS:L357-478` **`arcstuff`** (5 hits) — `Errors in conversion!  Original form`; `No errors in conversion, file passed`

### `OVL51` (overlay, 11,293 B) → suggested `FILE6`
- `rgy2k:RENEGADE__rgy2ksrc/file6.pas:L304-587` **`editbatch`** (18 hits) — `Please wait, copying files from CD-R`; `Autologoff after file transfer?`
- `rgy2k:RENEGADE__rgy2ksrc/file6.pas:L198-303` **`wasok`** (6 hits) — `^7Tried batch download`; `for the download of`
- `rgy2k:RENEGADE__rgy2ksrc/file6.pas:L639-661` **`removebatchfiles`** (3 hits) — `deleted from batch.`; `Queue now empty.`
- `rgy2k:RENEGADE__rgy2ksrc/file8.pas:L179-346` **`send`** (2 hits) — `Autologoff after file transfer?`; `Invalid entry.`
- `rgy2k:RENEGADE__rgy2ksrc/file1.pas:L123-233` **`dlx`** (3 hits) — `for the download of`; `You received`
- `rgy2k:RENEGADE__rgy2ksrc/file6.pas:L82-117` **`showprots`** (5 hits) — `protres`; `protsul`

### `OVL52` (overlay, 9,000 B) → suggested `FILE12`
- `rgy2k:RENEGADE__rgy2ksrc/file12.pas:L132-535` **`UpFile`** (52 hits) — `^1If you batch upload files IN ADDIT`; `enter file descriptions for each fil`
- `tg25:FILE12.PAS:L134-489` **`plural`** (24 hits) — `enter file descriptions for each fil`; `If you continue, and batch upload fi`
- `rgy2k:RENEGADE__rgy2ksrc/file1.pas:L726-1050` **`ul`** (9 hits) — `Sorry, no upload time refund may be `; `^8--->^3 Upload failure: Main BBS dr`
- `imp71:IMPULSE__imp71src/FILE12.PAS:L137-373` **`plural`** (7 hits) — `Hanging up and taking phone off hook`; `Ready to receive batch queue!`
- `tg25:FILE1.PAS:L562-858` **`ul`** (6 hits) — `Sorry, no upload time refund may be `; `Save file for a later resume?`
- `rgy2k:RENEGADE__rgy2ksrc/file12.pas:L536-549` **`batchinfo`** (3 hits) — `left in your download batch queue.`; `left in your upload batch queue.`

### `OVL53` (overlay, 9,225 B) → suggested `ARCHIVE1`
- `rgy2k:RENEGADE__rgy2ksrc/archive1.pas:L168-346` **`extracttotemp`** (20 hits) — `Extract files ([Enter]=All,V=View,Q=`; `^7Copy unsuccessful - insufficient s`
- `rgy2k:RENEGADE__rgy2ksrc/archive1.pas:L357-537` **`okname`** (17 hits) — `Temp archive menu (?=help) :`; `List files in directory`
- `tg25:ARCHIVE1.PAS:L373-551` **`okname`** (16 hits) — `Temp archive menu (?=help) :`; `List files in directory`
- `tg25:ARCHIVE1.PAS:L187-363` **`extracttotemp`** (13 hits) — `files in the TEMP directory.`; `Errors in decompression!`
- `tg25:ARCHIVE1.PAS:L124-148` **`conva`** (4 hits) — `Converting archive - stage two.`; `Converting archive - stage one.`
- `rgy2k:RENEGADE__rgy2ksrc/archive1.pas:L82-126` **`conva`** (2 hits) — `Converting archive - stage two.`; `Converting archive - stage one.`

### `OVL54` (overlay, 6,791 B) → suggested `ARCVIEW`
- `rgy2k:RENEGADE__rgy2ksrc/arcview.pas:L541-652` **`lfi`** (4 hits) — `:  ^4Please wait....`; `>shell.$$$`
- `tg25:FILE4.PAS:L402-514` **`lfi`** (2 hits) — `>shell.$$$`; `shell.$$$`

### `OVL55` (overlay, 1,753 B) → suggested `FILE14`
- `rgy2k:RENEGADE__rgy2ksrc/file14.pas:L53-66` **`dogifspecs`** (3 hits) — `^7NOT FOUND`; `NOTFOUND`
- `rgy2k:RENEGADE__rgy2ksrc/file14.pas:L67-105` **`addgifspecs`** (2 hits) — `Added GifSpecs to`; `NOTFOUND`
- `tg25:FILE14.PAS:L62-114` **`addgifspecs`** (2 hits) — `Added GifSpecs to`; `NOTFOUND`
- `imp71:IMPULSE__imp71src/FILE14.PAS:L62-112` **`addgifspecs`** (2 hits) — `Added GifSpecs to`; `NOTFOUND`
- `rgy2k:RENEGADE__rgy2ksrc/file14.pas:L17-52` **`getgifspecs`** (2 hits) — `NOTFOUND`; `BADGIF`
- `tg25:FILE14.PAS:L18-47` **`getgifspecs`** (2 hits) — `NOTFOUND`; `BADGIF`

### `OVL56` (overlay, 9,701 B) → suggested `FILE11`
- `rgy2k:RENEGADE__rgy2ksrc/file11.pas:L457-503` **`searchd`** (3 hits) — `Search all directories?`; `Search all conferences?`
- `rgy2k:RENEGADE__rgy2ksrc/file11.pas:L663-691` **`createtempdir`** (3 hits) — `Created temporary directory #`; `<< Temporary >>`
- `tg25:FILE11.PAS:L466-500` **`createtempdir`** (3 hits) — `Created temporary directory #`; `<< Temporary >>`
- `rgy2k:RENEGADE__rgy2ksrc/file11.pas:L29-108` **`pause_files`** (4 hits) — `will NOT be scanned.`; `WILL be scanned.`
- `rgy2k:RENEGADE__rgy2ksrc/file11.pas:L346-378` **`search`** (2 hits) — `Search all conferences?`; `^1Scanning ^5`
- `tg25:FILE9.PAS:L244-275` **`setdirs`** (2 hits) — `will NOT be scanned.`; `WILL be scanned.`

### `OVL57` (overlay, 7,830 B) → suggested `MENUS2`
- `rgy2k:RENEGADE__rgy2ksrc/menus2.pas:L19-163` **`readin`** (11 hits) — `Emergency System shutdown. Please ca`; `That menu is not available.`
- `rgy2k:RENEGADE__rgy2ksrc/menus2.pas:L174-224` **`sfl`** (3 hits) — `**No Commands on this menu**`; `^3NN:KK-Typ-Options`
- `rgy2k:RENEGADE__rgy2ksrc/menus.pas:L74-279` **`getcmd`** (4 hits) — `RIGHT_ARROW`; `DOWN_ARROW`
- `inq26:INIQUITY__inq26src/src/go/MENUS.PAS:L114-173` **`menuLoad`** (3 hits) — `GLOBAL.MNU`; `FIRSTCMD`
- `tg25:MENUS2.PAS:L26-114` **`readin`** (2 hits) — `FIRSTCMD`; `GTITLE`
- `imp71:IMPULSE__imp71src/MENUS2.PAS:L166-260` **`readin`** (2 hits) — `FIRSTCMD`; `GTITLE`

### `OVL58` (overlay, 9,472 B) → suggested `FILE10`
- `rgy2k:RENEGADE__rgy2ksrc/file10.pas:L55-474` **`editfile`** (48 hits) — `(-1 makes inactive for this file wit`; `There is no extended description for`
- `tg25:FILE10.PAS:L185-422` **`editfiles`** (17 hits) — `(-1 makes inactive for this file wit`; `New user name/# who uploaded it:`
- `imp71:IMPULSE__imp71src/FILE10.PAS:L185-436` **`editfiles`** (15 hits) — `(-1 makes inactive for this file wit`; `New user name/# who uploaded it:`
- `tg25:FILE10.PAS:L21-149` **`move`** (8 hits) — `Move file (Q=Quit,?=List,#=Move-to b`; `File does not actually exist.`
- `imp71:IMPULSE__imp71src/FILE10.PAS:L20-153` **`move`** (8 hits) — `Move file (Q=Quit,?=List,#=Move-to b`; `File does not actually exist.`
- `tg25:FILE9.PAS:L138-243` **`remove`** (7 hits) — `Uploader name does not match user na`; `No matching files.`

### `OVL59` (overlay, 29,634 B) → suggested `SYSOP3`
- `rgy2k:RENEGADE__rgy2ksrc/sysop3.pas:L792-1243` **`chrecords`** (88 hits) — `Access denied - This user is protect`; `Enter user name, #, or partial searc`
- `rgy2k:RENEGADE__rgy2ksrc/sysop3.pas:L111-204` **`shi1`** (48 hits) — `^1 W. Password  : [Not Shown]`; `^8Note: ^3User is on node`
- `tg25:SYSOP3.PAS:L788-1129` **`lcmds3`** (28 hits) — `Access denied - This user is protect`; `Enter user name, #, or partial searc`
- `imp71:IMPULSE__imp71src/SYSOP3.PAS:L921-1281` **`lcmds3`** (26 hits) — `Access denied - This user is protect`; `Enter user name, #, or partial searc`
- `rgy2k:RENEGADE__rgy2ksrc/sysop3.pas:L475-646` **`get_f_ac`** (28 hits) — `^30-9,AGPKN^1: Change option`; `Which AR flag? <CR>=Quit :`
- `tg25:SYSOP3.PAS:L432-586` **`get_f_ac`** (21 hits) — `Which AR flag? <CR>=Quit :`; `Toggle options on/off`

### `OVL60` (overlay, 13,178 B) → suggested `CUSER`
- `rgy2k:RENEGADE__rgy2ksrc/cuser.pas:L571-598` **`mailbox`** (6 hits) — `Do you want to close your mailbox?`; `Do you want to forward your mail?`
- `rgy2k:RENEGADE__rgy2ksrc/cuser.pas:L204-297` **`doname`** (6 hits) — `^1Enter your handle, or your real fi`; `^1Enter your first & last name.`
- `rgy2k:RENEGADE__rgy2ksrc/cuser.pas:L131-183` **`docitystate`** (5 hits) — `Enter new city & state abbreviation:`; `^1Please enter only your city:`
- `rgy2k:RENEGADE__rgy2ksrc/cuser.pas:L329-400` **`dopw`** (5 hits) — `Please enter your password again for`; `^7You cannot use that password!`
- `rgy2k:RENEGADE__rgy2ksrc/cuser.pas:L496-536` **`dozipcode`** (3 hits) — `^1Enter your postal code (LNLNLN for`; `^1Enter your zipcode: #####-####`
- `rgy2k:RENEGADE__rgy2ksrc/cuser.pas:L672-690` **`tog_editor`** (3 hits) — `You must use ansi to use the full sc`; `Full screen editor disabled.`

### `OVL61` (overlay, 3,904 B) → suggested `FILE9`
- `rgy2k:RENEGADE__rgy2ksrc/file9.pas:L51-101` **`dir`** (6 hits) — `Volume in drive`; `File not found`
- `imp71:IMPULSE__imp71src/FILE9.PAS:L53-102` **`dir`** (2 hits) — `File not found`; `Directory of`
- `tg25:FILE9.PAS:L56-99` **`dir`** (2 hits) — `Directory of`; `bytes free`

### `OVL62` (overlay, 8,695 B) → suggested `BOOT`
- `rgy2k:RENEGADE__rgy2ksrc/boot.pas:L77-456` **`findbadpaths`** (57 hits) — `Bad or missing STRING.DAT.  Obtain a`; `Bad or missing CONFRENC.DAT - creati`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2b.pas:L57-260` **`WhichBaud`** (17 hits) — `CONNECT 115200`; `CONNECT 16800`
- `imp71:IMPULSE__imp71src/WFCMENU.PAS:L89-147` **`getresultcode`** (16 hits) — `CONNECT 115200`; `CONNECT 16800`
- `tg25:INITP.PAS:L243-535` **`findbadpaths`** (11 hits) — `Bad or missing EVENTS.DAT - creating`; `This path is bad or missing.`
- `rgy2k:RENEGADE__rgy2ksrc/boot.pas:L473-582` **`init`** (4 hits) — `WARNING: SHARE.EXE should be loaded `; `WARNING: No node number specified. D`
- `imp71:IMPULSE__imp71src/INITP.PAS:L143-551` **`findbadpaths`** (6 hits) — `This path is bad or missing.`; `protocol.dat`

### `OVL63` (overlay, 6,459 B) → suggested `SCRIPT`
- `rgy2k:RENEGADE__rgy2ksrc/script.pas:L304-362` **`exactmatch`** (4 hits) — `That user has not completed the ques`; `Answers file not found.`
- `rgy2k:RENEGADE__rgy2ksrc/script.pas:L36-296` **`dumptofile`** (4 hits) — `* Answered InfoForm "`; `* Infoform not found:`
- `rgy2k:RENEGADE__rgy2ksrc/script.pas:L363-398` **`readasw1`** (3 hits) — `InfoForm answer file not found: "`; `List entire answer file?`
- `tg25:MISC4.PAS:L307-341` **`readasw1`** (3 hits) — `InfoForm answer file not found: "`; `List entire answer file?`
- `imp71:IMPULSE__imp71src/MISC4.PAS:L226-260` **`readasw1`** (3 hits) — `InfoForm answer file not found: "`; `List entire answer file?`
- `tg25:MISC4.PAS:L237-306` **`usernmatch`** (2 hits) — `InfoForm answer file not found: "`; `": unable to open.`

### `OVL64` (overlay, 3,933 B) → suggested `USER`
- `rgy2k:RENEGADE__rgy2ksrc/user.pas:L25-90` **`listconfs`** (3 hits) — `No such conference.`; `Conference joined.`

### `OVL66` (overlay, 10,340 B) → suggested `DOORS`
- `rgy2k:RENEGADE__rgy2ksrc/doors.pas:L393-471` **`dodoorfunc`** (9 hits) — `Outputting CALLINFO.BBS ...`; `Outputting DORINFO1.DEF ...`
- `rgy2k:RENEGADE__rgy2ksrc/doors.pas:L271-333` **`bo`** (12 hits) — `8  { Databits }`; `12/31/99 23:59`
- `tg25:DOORS.PAS:L227-282` **`bo`** (11 hits) — `8  { Databits }`; `12/31/99 23:59`
- `imp71:IMPULSE__imp71src/DOORS.PAS:L251-321` **`dodoorfunc`** (3 hits) — `Outputting DORINFO1.DEF ...`; `Outputting CHAIN.TXT ...`
- `rgy2k:RENEGADE__rgy2ksrc/doors.pas:L140-216` **`write_door_sys`** (4 hits) — `PASSWORD`; `door.sys`
- `rgy2k:RENEGADE__rgy2ksrc/doors.pas:L93-139` **`write_dorinfo1_def`** (2 hits) — `dorinfo1.def`; `BAUD,N,8,1`

### `OVL70` (overlay, 5,737 B) → suggested `SYSOP4`
- `rgy2k:RENEGADE__rgy2ksrc/sysop4.pas:L164-417` **`pl`** (19 hits) — `Not all of file read.`; `Illegal filename.`
- `tg25:SYSOP4.PAS:L203-463` **`pl`** (17 hits) — `Not all of file read.`; `Error reading file.`
- `rgy2k:RENEGADE__rgy2ksrc/archive1.pas:L357-537` **`okname`** (2 hits) — `Illegal filename.`; `Filename:`
- `tg25:ARCHIVE1.PAS:L373-551` **`okname`** (2 hits) — `Illegal filename.`; `Filename:`
- `rgy2k:RENEGADE__rgy2ksrc/mail1.pas:L1279-1583` **`uploadfile`** (2 hits) — `Replace line`; `Delete line`
- `tg25:MAIL1.PAS:L357-576` **`inputthemessage`** (2 hits) — `Replace line`; `Delete line`

### `OVL71` (overlay, 6,494 B) → suggested `FILE0`
- `rgy2k:RENEGADE__rgy2ksrc/file0.pas:L48-59` **`baddlpath`** (4 hits) — `Invalid DL path (file base #`; `: Unable to perform command.`
- `rgy2k:RENEGADE__rgy2ksrc/file0.pas:L60-71` **`badulpath`** (4 hits) — `Invalid UL path (file base #`; `: Unable to perform command.`
- `rgy2k:RENEGADE__rgy2ksrc/file0.pas:L338-376` **`verbfileinfo`** (3 hits) — `^7   No extended description.^2 (`; `^5   No extended description.`
- `rgy2k:RENEGADE__rgy2ksrc/file0.pas:L169-217` **`fileinfo`** (4 hits) — `^1Time to download : ^5`; `Ask (Request File)`
- `tg25:FILE0.PAS:L62-75` **`baddlpath`** (2 hits) — `Invalid DL path (file base #`; `: Unable to perform command.`
- `imp71:IMPULSE__imp71src/FILE0.PAS:L64-75` **`baddlpath`** (2 hits) — `Invalid DL path (file base #`; `: Unable to perform command.`

### `OVL73` (overlay, 2,037 B) → suggested `COMMON1`
- `rgy2k:RENEGADE__rgy2ksrc/common1.pas:L22-44` **`checkpw`** (2 hits) — `--> SysOp Password Failure =`; `SysOp Password:`
- `rgy2k:RENEGADE__rgy2ksrc/common1.pas:L119-137` **`inittrapfile`** (2 hits) — `***** Renegade User Audit -`; `trap.log`
