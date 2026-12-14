#!/bin/bash

export ENTITLEMENTS=${GITHUB_WORKSPACE}/.github/workflows/entitlements.plist

cd bin

# Use Depth First

# Python Frameworks

find ./Sigil.app/Contents/Frameworks/Python.framework/Versions/${PY_VER}/lib/ -type f -perm -u=x -exec codesign --force --verbose --options=runtime --entitlements=${ENTITLEMENTS} --timestamp -s "${CODE_SIGN_ID}" {} \;
find ./Sigil.app/Contents/Frameworks/Python.framework/Versions/${PY_VER}/bin/ -type f -perm -u=x -exec codesign --force --verbose --options=runtime --entitlements=${ENTITLEMENTS} --timestamp -s "${CODE_SIGN_ID}" {} \;
find ./Sigil.app/Contents/Frameworks/Python.framework/Versions/${PY_VER}/lib/ -type f -name "*dylib" -exec codesign --force --verbose --options=runtime --entitlements=${ENTITLEMENTS} --timestamp -s "${CODE_SIGN_ID}" {} \;
find ./Sigil.app/Contents/Frameworks/Python.framework/Versions/${PY_VER}/lib/ -type f -name "*so" -exec codesign --force --verbose --options=runtime --entitlements=${ENTITLEMENTS} --timestamp -s "${CODE_SIGN_ID}" {} \;
find ./Sigil.app/Contents/Frameworks/Python.framework/Versions/${PY_VER}/lib/ -type f -name "*.a" -exec codesign --force --verbose --options=runtime --entitlements=${ENTITLEMENTS} --timestamp -s "${CODE_SIGN_ID}" {} \;
find ./Sigil.app/Contents/Frameworks/Python.framework/Versions/${PY_VER}/lib/ -type f -name "*libitclstub*" -exec codesign --force --verbose --options=runtime --entitlements=${ENTITLEMENTS} --timestamp -s "${CODE_SIGN_ID}" {} \;
codesign --force --options=runtime --entitlements=${ENTITLEMENTS} --deep --verbose --timestamp -s "${CODE_SIGN_ID}" ./Sigil.app/Contents/Frameworks/Python.framework/Versions/${PY_VER}/Resources/Python.app
codesign --force --deep --verbose -s "${CODE_SIGN_ID}" --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/Python.framework

# Then the Qt Frameworks
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtConcurrent.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtCore.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtDBus.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtGui.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtNetwork.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtOpenGL.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtOpenGLWidgets.framework/Versions/A
# codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtPositioning.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtPdf.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtPrintSupport.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtQml.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtQmlMeta.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtQmlModels.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtQmlWorkerScript.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtVirtualKeyboardQml.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtQuick.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtQuickWidgets.framework/Versions/A
# codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtSerialPort.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtSvg.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtUiTools.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtVirtualKeyboard.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtWebChannel.framework/Versions/A
# first codesign the internal QtWebEngineProcess.app
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtWebEngineCore.framework/Versions/A/Helpers/QtWebEngineProcess.app
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtWebEngineCore.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtWebEngineWidgets.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtWidgets.framework/Versions/A
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/QtXml.framework/Versions/A

# Then Qt PlugIns
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/iconengines/libqsvgicon.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqgif.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqicns.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqico.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqjpeg.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqmacheif.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqmacjp2.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqpdf.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqtga.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqtiff.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqwbmp.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqsvg.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqwebp.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqavif.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqjpegxl6.dylib

codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/networkinformation/libqapplenetworkinformation.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/platforminputcontexts/libqtvirtualkeyboardplugin.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/platforms/libqcocoa.dylib
# codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/position/libqtposition_cl.dylib
# codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/position/libqtposition_nmea.dylib
# codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/position/libqtposition_positionpoll.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/styles/libqmacstyle.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/tls/libqcertonlybackend.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/tls/libqsecuretransportbackend.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/imageformats/libqsvg.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/PlugIns/tls/libqopensslbackend.dylib

# other dylibs
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/lib/libhunspell.dylib
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/lib/libsigilgumbo.dylib
# codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/liblzma.5.dylib
# codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app/Contents/Frameworks/libz.1.dylib

# Finally codesign the app bundle itself
codesign -s "${CODE_SIGN_ID}"  --options=runtime --entitlements=${ENTITLEMENTS} --timestamp ./Sigil.app

# Then test it
codesign -vvvv --deep --strict ./Sigil.app
spctl --verbose=4 --assess --type execute ./Sigil.app
