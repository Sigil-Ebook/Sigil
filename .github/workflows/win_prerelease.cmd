@echo off

call "C:\Program Files\Microsoft Visual Studio\18\Enterprise\VC\Auxiliary\Build\vcvarsall.bat" x64
echo "RUNNER_WORKSPACE = %RUNNER_WORKSPACE%"
echo "GITHUB_WORKSPACE = %GITHUB_WORKSPACE%"
echo "PATH = %PATH%"


echo "SHORT_SHA = %SHORT_SHA%"

echo "QT = %QT%"
echo "PYTHON = %PYTHON%"
echo "INNO = %INNO%"

where cmake.exe
where python.exe
where qmake.exe
where ISCC.exe

echo "This is the Windows Release" >> %GITHUB_WORKSPACE%\\"Sigil-%SHORT_SHA%-Windows-x64.exe