#!/bin/bash

echo "RUNNER_WORKSPACE = ${RUNNER_WORKSPACE}"
echo "GITHUB_WORKSPACE = ${GITHUB_WORKSPACE}"
echo "PATH = ${PATH}"

echo "Qt6_DIR = ${Qt6_DIR}"
echo "Qt6_Dir = ${Qt6_Dir}"
echo "SHORT_SHA = ${SHORT_SHA}"
echo "QT_PLUGIN_PATH = ${QT_PLUGIN_PATH}"

echo "PY_VER = ${PY_VER}"
echo "QT = ${QT}"
echo "MACOSX_DEPLOYMENT_TARGET = ${MACOSX_DEPLOYMENT_TARGET}"
echo "ARCH = ${ARCH}"

which cmake
which python
which qmake

cd ${RUNNER_WORKSPACE}/build

cmake -DPKG_SYSTEM_PYTHON=1 \
-DCMAKE_OSX_DEPLOYMENT_TARGET=${MACOSX_DEPLOYMENT_TARGET} \
-DCMAKE_BUILD_TYPE=Release \
-DCMAKE_CXX_FLAGS=-Wno-inconsistent-missing-override \
-DCMAKE_PREFIX_PATH=${RUNNER_WORKSPACE}/${QT}/lib/cmake \
-DCMAKE_OSX_SYSROOT=/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/ ${GITHUB_WORKSPACE}
make -j$(getconf _NPROCESSORS_ONLN)

echo 'Deploying App'
make addframeworks
bash ${GITHUB_WORKSPACE}/ci_scripts/rpath_adjust.sh
bash ${GITHUB_WORKSPACE}/.github/workflows/codesign_for_notarize.sh

cd ./bin
tar -cJf Sigil.app-${SHORT_SHA}-Mac-${ARCH}.tar.xz Sigil.app
cp Sigil.app-${SHORT_SHA}-Mac-${ARCH}.tar.xz ${GITHUB_WORKSPACE}