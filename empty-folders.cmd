@echo off
setlocal

:: empty-folders.cmd <folder> [--delete]
:: Finds folders that contain nothing (no files anywhere inside).
:: --delete removes them, deepest first, after asking once.

if "%~1"=="" (
    echo usage: %~n0 ^<folder^> [--delete]
    exit /b 1
)
if not exist "%~1\" (
    echo folder not found: %~1
    exit /b 1
)
set "DIR=%~f1"
set "DEL=0"
if /i "%~2"=="--delete" set "DEL=1"

powershell -NoProfile -Command ^
  "$dirs = Get-ChildItem -LiteralPath $env:DIR -Recurse -Directory -Force -ErrorAction SilentlyContinue | Sort-Object { $_.FullName.Length } -Descending;" ^
  "$empty = $dirs | Where-Object { -not (Get-ChildItem -LiteralPath $_.FullName -Recurse -File -Force -ErrorAction SilentlyContinue | Select-Object -First 1) };" ^
  "if (-not $empty) { '  no empty folders'; exit 0 }" ^
  "$empty | ForEach-Object { '  ' + $_.FullName };" ^
  "''; '  {0} empty folders' -f @($empty).Count;" ^
  "if ($env:DEL -ne '1') { '  add --delete to remove them'; exit 0 }" ^
  "$a = Read-Host '  delete them? [y/N]'; if ($a -ne 'y') { exit 0 }" ^
  "$n = 0; foreach ($d in $empty) { if (Test-Path -LiteralPath $d.FullName) { Remove-Item -LiteralPath $d.FullName -Recurse -Force -ErrorAction SilentlyContinue; if (-not (Test-Path -LiteralPath $d.FullName)) { $n++ } } };" ^
  "'  removed {0}' -f $n"
exit /b 0
