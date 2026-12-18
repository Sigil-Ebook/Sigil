@echo off

call "C:\Program Files\Microsoft Visual Studio\18\Enterprise\VC\Auxiliary\Build\vcvarsall.bat" x64
echo "RUNNER_WORKSPACE = %RUNNER_WORKSPACE%"
echo "GITHUB_WORKSPACE = %GITHUB_WORKSPACE%"

echo "SHORT_SHA = %SHORT_SHA%"

echo "QT = %QT%"
echo "PYTHON = %PYTHON%"
echo "INNO = %INNO%"

where cmake.exe

cd %RUNNER_WORKSPACE%\\build
cmake %GITHUB_WORKSPACE% ^
-G "Ninja" ^
-DINNO_COMP=lzma2/ultra64 ^
-DPython3_EXECUTABLE="%PYTHON%\python.exe" ^
-DCMAKE_BUILD_TYPE=Release ^
-DQt6_DIR="%RUNNER_WORKSPACE%\%QT%\lib\cmake\Qt6"
ninja -j2

ninja -j2 makeinstaller

for %%F in ("%RUNNER_WORKSPACE%\build\installer\*.exe") do (
    copy /Y "%%~fF" "%GITHUB_WORKSPACE%\\Sigil-%SHORT_SHA%-Windows-x64-Setup.exe"
)
