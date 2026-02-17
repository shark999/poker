@echo off
setlocal enabledelayedexpansion

echo ===============================
echo PT4 Stats Viewer - RUN (v0.2.8)
echo ===============================
echo.

cd /d "%~dp0"

echo [1/3] dotnet --info
dotnet --info
echo.

echo [2/3] Restore + Build
dotnet restore
if %errorlevel% neq 0 (
  echo.
  echo Restore failed.
  pause
  exit /b 1
)

dotnet build -c Debug
if %errorlevel% neq 0 (
  echo.
  echo Build failed.
  pause
  exit /b 1
)

echo.
echo [3/3] Run
dotnet run --project PT4StatsViewer\PT4StatsViewer.csproj
echo.
pause
