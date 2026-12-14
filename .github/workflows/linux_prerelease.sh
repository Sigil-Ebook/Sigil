#!/bin/bash

echo "RUNNER_WORKSPACE = ${RUNNER_WORKSPACE}"
echo "GITHUB_WORKSPACE = ${GITHUB_WORKSPACE}"
echo "PATH = ${PATH}"
echo "SHORT SHA = ${SHORT_SHA}"

echo "This is the Appimage Release" | tee ${GITHUB_WORKSPACE}/Sigil-$SHORT_SHA-x86_64.AppImage