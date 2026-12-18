@echo off
setlocal
rem ==========================================================================
rem  Wack'd (NINE HANDS | DSP) - compilation locale Windows
rem  Prerequis : Visual Studio 2022 (charge "Developpement Desktop en C++"),
rem              CMake 3.22 ou plus, Git (pour telecharger JUCE au 1er build)
rem  Usage : double-clic, ou  COMPILER-Windows.bat "D:\Mes VST3"
rem          (sans argument : C:\Program Files\Common Files\VST3)
rem ==========================================================================
cd /d "%~dp0"
set "DEST=%~1"
if "%DEST%"=="" set "DEST=C:\Program Files\Common Files\VST3"

where cmake >nul 2>nul || (echo [ERREUR] CMake introuvable : installez-le depuis cmake.org ^(cochez "Add to PATH"^). & pause & exit /b 1)
where git   >nul 2>nul || (echo [ERREUR] Git introuvable : installez-le depuis git-scm.com. & pause & exit /b 1)

echo === Configuration (le 1er passage telecharge JUCE 8.0.15, quelques minutes) ===
cmake -B build -G "Visual Studio 17 2022" -A x64 || (echo [ERREUR] configuration & pause & exit /b 1)
echo === Compilation Release ===
cmake --build build --config Release --parallel || (echo [ERREUR] compilation & pause & exit /b 1)

set "OUT=build\Wackd_artefacts\Release\VST3\Wackd.vst3"
if not exist "%OUT%" (echo [ERREUR] %OUT% introuvable & pause & exit /b 1)
echo === Installation dans "%DEST%" ===
if not exist "%DEST%" mkdir "%DEST%"
if exist "%DEST%\Wackd.vst3" rmdir /s /q "%DEST%\Wackd.vst3"
xcopy /e /i /y /q "%OUT%" "%DEST%\Wackd.vst3" >nul
if errorlevel 1 (
  echo [!] Copie refusee : relancez ce fichier en tant qu'administrateur,
  echo     ou copiez vous-meme %CD%\%OUT%
) else (
  echo Done : Wackd.vst3 installe dans "%DEST%". Relancez l'analyse des plugins dans Reaper.
)
pause
