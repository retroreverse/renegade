@echo off
rem Build Renegade BBS 05-11-96 v5-11Exp (RENEGADE.EXE + RENEGADE.OVR)
rem Requires: Borland Turbo Pascal 7.0 retail (TPC.EXE + TURBO.TPL on PATH, or set TPC=path\to\TPC.EXE)
set OUTDIR=%1
if .%OUTDIR%==. set OUTDIR=BUILD
set COMP=%TPC%
if .%COMP%==. set COMP=TPC
if not exist %OUTDIR%\NUL mkdir %OUTDIR%
%COMP% /B /L /$G+ /$I- /E%OUTDIR% /U%OUTDIR%;SRC /ISRC /OSRC SRC\RENEGADE.PAS
if errorlevel 1 goto fail
echo.
echo Build succeeded: %OUTDIR%\RENEGADE.EXE and %OUTDIR%\RENEGADE.OVR
goto done
:fail
echo.
echo Build FAILED. Ensure Borland Turbo Pascal 7.0 retail TPC.EXE is on PATH or set TPC=path\to\TPC.EXE
:done
set OUTDIR=
set COMP=
