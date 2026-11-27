@echo off
setlocal enabledelayedexpansion
rem ============================================================
rem  Joins app_part0.bin ... app_partN.bin into one file,
rem  checks size and SHA-256, and only then copies it into place.
rem  The agent fills the four values below for each release.
rem ============================================================

set OUT=app.asar
set PARTS=<NUMBER_OF_PARTS>
set EXPECT_SIZE=<SIZE_IN_BYTES>
set EXPECT_SHA=<sha256 lowercase>
set TARGET=<path to game folder>\resources\app.asar

set LIST=
for /l %%i in (0,1,%PARTS%) do (
  if %%i lss %PARTS% (
    if not exist app_part%%i.bin (echo Missing app_part%%i.bin & pause & exit /b 1)
    if defined LIST (set LIST=!LIST!+app_part%%i.bin) else (set LIST=app_part%%i.bin)
  )
)
copy /b !LIST! %OUT% >nul

for %%A in (%OUT%) do set SIZE=%%~zA
if not "%SIZE%"=="%EXPECT_SIZE%" (echo Size mismatch: %SIZE% vs %EXPECT_SIZE% & pause & exit /b 1)

for /f "skip=1 tokens=* delims=" %%H in ('certutil -hashfile %OUT% SHA256 ^| findstr /v ":"') do (
  set GOT=%%H
  goto :gotsha
)
:gotsha
set GOT=%GOT: =%
if /i not "%GOT%"=="%EXPECT_SHA%" (echo SHA-256 mismatch & echo got %GOT% & pause & exit /b 1)

copy /y %OUT% "%TARGET%" >nul || (echo Could not write %TARGET% & pause & exit /b 1)
echo OK: size and SHA-256 verified, installed to %TARGET%
pause
