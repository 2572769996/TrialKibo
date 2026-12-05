@echo off
setlocal
set "VS=C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools"
call "%VS%\VC\Auxiliary\Build\vcvars64.bat"
if errorlevel 1 exit /b 1
cd /d D:\cursorwork\trial-kibo
if not exist build mkdir build
cl /nologo /std:c++20 /utf-8 /EHsc /MD /W4 /O2 /LD /Zc:threadSafeInit- /DUNICODE /D_UNICODE /I "D:\cursorwork\Cabbird-src\Cabbird-main\include" plugin.cpp /Fo:build\plugin.obj /Fe:build\plugin.dll /link /INCREMENTAL:NO
if errorlevel 1 exit /b 1
set "DEST=C:\Users\zhwen\Desktop\新建文件夹\新建文件夹\Cabbird\plugins\TrialKibo"
if not exist "%DEST%" mkdir "%DEST%"
copy /y build\plugin.dll "%DEST%\plugin.dll"
copy /y manifest.json "%DEST%\manifest.json"
echo built and copied
