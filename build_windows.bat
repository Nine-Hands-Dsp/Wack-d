@echo off
setlocal
rem ==========================================================================
rem  Wackd (Nine Hands DSP) - compilation Windows
rem  Prerequis : Visual Studio 2022 (Developpement Desktop en C++) + CMake 3.22+
rem  JUCE 8.0.15 : dossier JUCE\ a cote de ce fichier, sinon telecharge (sans git)
rem  Usage : build_windows.bat            -> dist\Wackd.vst3
rem          build_windows.bat install    -> copie aussi dans C:\Program Files\Common Files\VST3
rem ==========================================================================
cd /d "%~dp0"
where cmake >nul 2>nul || (echo [ERREUR] CMake introuvable : installez-le depuis cmake.org ^(Add to PATH^). & pause & exit /b 1)
set "HERE=%CD%"
if not "%HERE:~200,1%"=="" echo [!] Chemin tres long : rapprochez le dossier de la racine du disque si la compilation echoue (limite de 260 caracteres).
if exist "build\_deps\juce-subbuild" if not exist "build\_deps\juce-src\CMakeLists.txt" rmdir /s /q "build\_deps\juce-subbuild"

cmake -B build -G "Visual Studio 17 2022" -A x64 || (echo [ERREUR] configuration & pause & exit /b 1)
cmake --build build --config Release --parallel || (echo [ERREUR] compilation & pause & exit /b 1)

if exist dist\Wackd.vst3 rmdir /s /q dist\Wackd.vst3
xcopy /e /i /y /q "build\Wackd_artefacts\Release\VST3\Wackd.vst3" "dist\Wackd.vst3" >nul
echo Done : dist\Wackd.vst3
if /i "%~1"=="install" (
  if exist "C:\Program Files\Common Files\VST3\Wackd.vst3" rmdir /s /q "C:\Program Files\Common Files\VST3\Wackd.vst3"
  xcopy /e /i /y /q "dist\Wackd.vst3" "C:\Program Files\Common Files\VST3\Wackd.vst3" >nul && echo Installe dans C:\Program Files\Common Files\VST3 || echo [!] Copie refusee : relancez en tant qu'administrateur.
)
pause
