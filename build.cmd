@echo off
setlocal
set "ROOT=%~dp0"
cd /d "%ROOT%"

if not defined VSDEVCMD (
  set "VS=C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools"
  if not exist "%VS%\VC\Auxiliary\Build\vcvars64.bat" set "VS=C:\Program Files\Microsoft Visual Studio\2022\Community"
  if not exist "%VS%\VC\Auxiliary\Build\vcvars64.bat" set "VS=C:\Program Files\Microsoft Visual Studio\2022\Professional"
  if not exist "%VS%\VC\Auxiliary\Build\vcvars64.bat" set "VS=C:\Program Files\Microsoft Visual Studio\2022\Enterprise"
  call "%VS%\VC\Auxiliary\Build\vcvars64.bat"
  if errorlevel 1 exit /b 1
)

if not defined CABIRD_ROOT set "CABIRD_ROOT=%ROOT%..\Cabbird-src\Cabbird-main"
if not exist "%CABIRD_ROOT%\include\cabbird\sdk\cpp.hpp" (
  echo [error] Cabbird SDK not found. Set CABIRD_ROOT to your Cabbird source root.
  echo         Expected: %%CABIRD_ROOT%%\include\cabbird\sdk\cpp.hpp
  echo         Tried: "%CABIRD_ROOT%"
  exit /b 1
)

if not exist build mkdir build
cl /nologo /std:c++20 /utf-8 /EHsc /MD /W4 /O2 /LD /Zc:threadSafeInit- /DUNICODE /D_UNICODE /I "%CABIRD_ROOT%\include" plugin.cpp /Fo:build\plugin.obj /Fe:build\plugin.dll /link /INCREMENTAL:NO user32.lib
if errorlevel 1 exit /b 1

if not exist dist\TrialKibo\out mkdir dist\TrialKibo\out
copy /y build\plugin.dll dist\TrialKibo\plugin.dll >nul
copy /y manifest.json dist\TrialKibo\manifest.json >nul
for %%F in (pet_names.txt pet_meta.txt pet_dna.txt pet_feature.txt mount_list.txt pet_skins.txt home_talents.txt) do (
  if exist out\%%F copy /y out\%%F dist\TrialKibo\out\%%F >nul
)
echo built: build\plugin.dll
echo staged: dist\TrialKibo\
