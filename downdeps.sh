#!/usr/local/bin/bash

set -e

# source ../OSBuild/env.sh

# SDK_URL="https://github.com/ravynsoft/ravynos/releases/download/linux_tc_0.2/ravynOS_Toolchain_Linux_x86.tar.xz"
SDK_URL="https://github.com/tpoechtrager/osxcross-open-sdk/releases/download/232a9d8/MacOSX26.0-open-sdk-232a9d8.tar.xz"
SDK_CORE_URL="https://github.com/tpoechtrager/osxcross-open-sdk/releases/download/232a9d8/MacOSX26.0-open-core-sdk-232a9d8.tar.xz"
MACKERNEL_SDK="https://github.com/acidanthera/MacKernelSDK.git"
OSX_CROSS_URL="https://github.com/tpoechtrager/osxcross.git"
# download stuff
mkdir -p .build/sdks
wget -O .build/sdks/MacOSX26.0.sdk.tar.xz $SDK_URL
git clone $MACKERNEL_SDK .build/sdks/mackernelsdk

# build deps
#
git clone $OSX_CROSS_URL .build/sdks/osxcross

echo "--> build toolchain"
cp .build/sdks/MacOSX26.0.sdk.tar.xz .build/sdks/osxcross/tarballs
cd .build/sdks/osxcross
BUILD_FLAVOR=llvm TARGET_DIR=../build/toolchain ENABLE_ARCHS="x86_64" ./build
